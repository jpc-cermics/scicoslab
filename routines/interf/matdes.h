#ifndef MATDES_SCI 
#define MATDES_SCI 

#ifdef WITH_MALLOC_FPTR 
#define hstk(x) (((long long *) (*((double **) &C2F(stack).stkptr))) + x-1 )
#else /* MALLOC_FPTR */
#define hstk(x) (((long long *)C2F(stack).Stk) + x-1 )
#endif /* MALLOC_FPTR */
#endif /* MATDES_SCI */
