*  =====================================================================
       SUBROUTINE zunmlq( SIDE, TRANS, M, N, K, A, LDA, TAU, C, LDC,
     $                   WORK, LWORK, INFO )
*
*  -- LAPACK computational routine (version 3.7.0) --
*  -- LAPACK is a software package provided by Univ. of Tennessee,    --
*  -- Univ. of California Berkeley, Univ. of Colorado Denver and NAG Ltd..--
*     December 2016
*
*     .. Scalar Arguments ..
       CHARACTER          SIDE, TRANS
       INTEGER            INFO, K, LDA, LDC, LWORK, M, N
*     ..
*     .. Array Arguments ..
       COMPLEX*16         A( LDA,* ), C( LDC,* ), TAU(* ), WORK(* )
*     ..
*
*  =====================================================================
*
*     .. Parameters ..
       INTEGER            NBMAX, LDT, TSIZE
       parameter( nbmax = 64, ldt = nbmax+1,
     $                     tsize = ldt*nbmax )
*     ..
*     .. Local Scalars ..
       LOGICAL            LEFT, LQUERY, NOTRAN
       CHARACTER          TRANST
       INTEGER            I, I1, I2, I3, IB, IC, IINFO, IWT, JC, LDWORK,
     $                   lwkopt, mi, nb, nbmin, ni, nq, nw
*     ..
*     .. External Functions ..
       LOGICAL            LSAME
       INTEGER            ILAENV
       EXTERNAL           lsame, ilaenv
*     ..
*     .. External Subroutines ..
       EXTERNAL           xerbla, zlarfb, zlarft, zunml2
*     ..
*     .. Intrinsic Functions ..
       INTRINSIC          max, min
*     ..
*     .. Executable Statements ..
*
*     Test the input arguments
*
       info = 0
       left = lsame( side, 'L' )
       notran = lsame( trans, 'N' )
       lquery = ( lwork.EQ.-1 )
*
*     NQ is the order of Q and NW is the minimum dimension of WORK
*
       IF( left ) THEN
          nq = m
          nw = n
       ELSE
          nq = n
          nw = m
       END IF
       IF( .NOT.left .AND. .NOT.lsame( side, 'R' ) ) THEN
          info = -1
       ELSE IF( .NOT.notran .AND. .NOT.lsame( trans, 'C' ) ) THEN
          info = -2
       ELSE IF( m.LT.0 ) THEN
          info = -3
       ELSE IF( n.LT.0 ) THEN
          info = -4
       ELSE IF( k.LT.0 .OR. k.GT.nq ) THEN
          info = -5
       ELSE IF( lda.LT.max( 1, k ) ) THEN
          info = -7
       ELSE IF( ldc.LT.max( 1, m ) ) THEN
          info = -10
       ELSE IF( lwork.LT.max( 1, nw ) .AND. .NOT.lquery ) THEN
          info = -12
       END IF
*
       IF( info.EQ.0 ) THEN
*
*        Compute the workspace requirements
*
          nb = min( nbmax, ilaenv( 1, 'ZUNMLQ', side // trans, m, n, k,
     $        -1 ) )
          lwkopt = max( 1, nw )*nb + tsize
          work( 1 ) = lwkopt
       END IF
*
       IF( info.NE.0 ) THEN
          CALL xerbla( 'ZUNMLQ', -info )
          RETURN
       ELSE IF( lquery ) THEN
          RETURN
       END IF
*
*     Quick return if possible
*
       IF( m.EQ.0 .OR. n.EQ.0 .OR. k.EQ.0 ) THEN
          work( 1 ) = 1
          RETURN
       END IF
*
       nbmin = 2
       ldwork = nw
       IF( nb.GT.1 .AND. nb.LT.k ) THEN
          IF( lwork.LT.nw*nb+tsize ) THEN
             nb = (lwork-tsize) / ldwork
            nbmin = max( 2, ilaenv( 2, 'ZUNMLQ', side // trans, m, n, k,
     $              -1 ) )
          END IF
       END IF
*
       IF( nb.LT.nbmin .OR. nb.GE.k ) THEN
*
*        Use unblocked code
*
          CALL zunml2( side, trans, m, n, k, a, lda, tau, c, ldc, work,
     $                iinfo )
       ELSE
*
*        Use blocked code
*
          iwt = 1 + nw*nb
          IF( ( left .AND. notran ) .OR.
     $       ( .NOT.left .AND. .NOT.notran ) ) THEN
             i1 = 1
             i2 = k
             i3 = nb
          ELSE
             i1 = ( ( k-1 ) / nb )*nb + 1
             i2 = 1
             i3 = -nb
          END IF
*
          IF( left ) THEN
             ni = n
             jc = 1
          ELSE
             mi = m
             ic = 1
          END IF
*
          IF( notran ) THEN
             transt = 'C'
          ELSE
             transt = 'N'
          END IF
*
          DO 10 i = i1, i2, i3
             ib = min( nb, k-i+1 )
*
*           Form the triangular factor of the block reflector
*           H = H(i) H(i+1) . . . H(i+ib-1)
*
             CALL zlarft( 'Forward', 'Rowwise', nq-i+1, ib, a( i, i ),
     $                   lda, tau( i ), work( iwt ), ldt )
             IF( left ) THEN
*
*              H or H**H is applied to C(i:m,1:n)
*
                mi = m - i + 1
                ic = i
             ELSE
*
*              H or H**H is applied to C(1:m,i:n)
*
                ni = n - i + 1
                jc = i
             END IF
*
*           Apply H or H**H
*
            CALL zlarfb( side, transt, 'Forward', 'Rowwise', mi, ni, ib,
     $                   a( i, i ), lda, work( iwt ), ldt,
     $                   c( ic, jc ), ldc, work, ldwork )
   10    CONTINUE
       END IF
       work( 1 ) = lwkopt
       RETURN
*
*     End of ZUNMLQ
*
       END

