 //%*****************************************************************************
 //% sqlp: solve an semidefinite-quadratic-linear program 
 //%       by infeasible path-following method. 
 //%
 //%  [obj,X,y,Z,info,runhist,Xiter,yiter,Ziter] = ...
 //%                  sqlp(blk,Avec,C,b,OPTIONS,X0,y0,Z0);
 //%
 //%  Input: blk: a cell array describing the block diagonal structure
 //%              of SQL data.
 //%        Avec: a cell array with Avec{p} = [svec(Ap1) ... svec(Apm)] 
 //%         b,C: data for the SQL instance.
 //%  (X0,y0,Z0): an initial iterate,
 //%              (if it is not given, the default is used).
 //%     OPTIONS: a structure that specifies parameters required in sqlp.m,
 //%              (if it is not given, the default in sqlparameters.m is used). 
 //%
 //%  Output: obj  = [<C,X> <b,y>].
 //%          (X,y,Z): an approximately optimal solution or a primal or dual
 //%                   infeasibility certificate. 
 //%          info = [termination-code  iters  gap 
 //%                  primal_infeas  dual_infeas  total-time].
 //%          runhist.pobj    = history of primal objective value. 
 //%          runhist.dobj    = history of dual   objective value.
 //%          runhist.gap     = history of <X,Z>. 
 //%          runhist.pinfeas = history of primal infeasibility. 
 //%          runhist.dinfeas = history of dual   infeasibility. 
 //%          runhist.cputime = history of cputime spent.
 //%          (Xiter,yiter,Ziter): last iterates.
 //%
 //%----------------------------------------------------------------------------
 //%  The OPTIONS structure specifies the required parameters: 
 //%      vers  gam  predcorr  expon  gaptol  inftol  steptol  
 //%      maxit  printyes  scale_data
 //%      (all have default values set in sqlparameters.m).
 //%
 //%  vers = version of the direction to use. 
 //%  gam  = steplength parameter
 //%         [default: gam = 0, it is adaptively selected within the algorithm]. 
 //%  gaptol = tolerance for duality gap as a fraction of the value of the 
 //%         objective functions   
 //%         [default 1e-8]
 //%  inftol = tolerance for stopping due to suspicion of infeasibility
 //%         [default 1e-13]
 //%  steptol = tolerance for stopping due to small steps 
 //%         [default 1e-6].
 //%  maxit = maximum number of iteration allowed
 //%         [default 50].
 //%  printyes = 1, if want to display result in each iteration, else = 0
 //%         [default 1].
 //%  scale_data = 1, if want to scale the data before solving the problem, 
 //%         else 0
 //%         [default 0].
 //%  randnstate = state to be used for matlab random normal generator
 //%         [default 0]. 
 //%
 //%*****************************************************************************
 //% SDPT3: version 3.0
 //% Copyright (c) 1997 by
 //% K.C. Toh, M.J. Todd, R.H. Tutuncu
 //% Last modified: 2 Feb 01
 //%*****************************************************************************
function [obj, X, y, Z, info, runhist, Xiter, yiter, Ziter]=sqlp(blk,Avec,C, ...
                                                                b,OPTIONS,X0, ...
                                                                y0,Z0)
   //%                                      
   //%-----------------------------------------
   //% get parameters from the OPTIONS structure. 
   //%-----------------------------------------
   //%
   //XX   global matlabversion ispc_hp_ibm
   //XX   global spdensity  iter  matfct_options  solve_ok
   //XX   global cachesize  smallblkdim
  warning('off')
  matlabversion = sscanf(version, '%f');
  matlabversion = matlabversion(1);
  ispc_hp_ibm = strncmp(computer, 'PC', 2) | strncmp(computer, 'HP', 2) | strncmp( ...
                                                                    computer, 'IBM',  ...
                                                                    3);
  if (nargin <= 4) | isempty(OPTIONS);
    sqlparameters;
  end;
  vers = OPTIONS.vers;
  gam = OPTIONS.gam;
  predcorr = OPTIONS.predcorr;
  expon = OPTIONS.expon;
  gaptol = OPTIONS.gaptol;
  inftol = OPTIONS.inftol;
  steptol = OPTIONS.steptol;
  maxit = OPTIONS.maxit;
  printyes = OPTIONS.printyes;
  scale_data = OPTIONS.scale_data;
  randnstate = OPTIONS.randnstate;
  spdensity = OPTIONS.spdensity;
  rmdepconstr = OPTIONS.rmdepconstr;
  cachesize = OPTIONS.cachesize;
  smallblkdim = OPTIONS.smallblkdim;
   //%
  if isempty(gam) | isempty(predcorr) | ~all([expon,gaptol,steptol]);
    fprintf('\n The variable OPTIONS in ** sqlparameters.m **');
    fprintf(' require default settings. \n');
    termcode = -10;
    return;
  end;
  if all(vers - [1,2]);
    error('*** vers must be 1 or 2 ***');
  end;
   //%
   //%-----------------------------------------
   //% convert matrices to cell arrays. 
   //%-----------------------------------------
   //%
  if ~iscell(Avec);
    Avec = {Avec};
  end;
  if ~iscell(C);
    C = {C};
  end;
  m = length(b);
  if all(size(Avec) == [size(blk, 1),m]);
    convertyes = zeros(size(blk, 1), 1);
    for p = 1: size(blk, 1)
      if strcmp(blk{p, 1}, 's') & all(size(Avec{p, 1}) == sum(blk{p, 2}))
        convertyes(p) = 1;
      end
    end
    if any(convertyes)
      fprintf(' sqlp: converting Avec into required format...\n');
      Avec = svec(blk, Avec, ones(size(blk, 1), 1));
    end
  end;
  if (nargin <= 5) | (isempty(X0) | isempty(y0) | isempty(Z0));
    [X0,y0,Z0] = infeaspt(blk, Avec, C, b);
  end
  X = X0;y = y0;Z = Z0;
   //XX   clear X0 y0 Z0; 
  if ~iscell(X);
    X = {X};
  end;
  if ~iscell(Z);
    Z = {Z};
  end;
   //%
   //%-----------------------------------------
   //% validate SDP data. 
   //%-----------------------------------------
   //%
  tstart = cputime;
  [Avec,C,X,Z] = validate(blk, Avec, C, b, X, y, Z);
   //%
   //%-----------------------------------------
   //% check if the matrices Ak are 
   //% linearly independent. 
   //%-----------------------------------------
   //%
  m0 = length(b);
  [Avec,b,y,indeprows,feasible] = checkdeprows(blk, Avec, b, y, rmdepconstr);
  if ~feasible
    fprintf(' sqlp: SDP is not feasible');
    return;
  end
   //%
   //%-----------------------------------------
   //% scale SDP data. Note: must be done only 
   //% after the computation of AAt
   //%-----------------------------------------
   //%
  normb2 = max(1, norm(b));normC2 = max(1, ops(C, 'norm'));
  if (scale_data)
    [Avec,C,b,X,y,Z,normA,normC,normb] = scaling(blk, Avec, C, b, X, y, Z);
  else 
    normA = 1;normC = 1;normb = 1;
  end
   //%
   //%-----------------------------------------
   //% find the combined list of non-zero 
   //% elements of Aj, j = 1:k, for each k. 
   //%-----------------------------------------
   //% 
  [Avec,C,X,Z,permA,permZ] = sortA(blk, Avec, C, X, Z);
  [isspA,nzlistA,nzlistAsum,isspAy,nzlistAy] = nzlist(blk, Avec);
  par.permA = permA;
  par.isspA = isspA;
  par.nzlistA = nzlistA;par.nzlistAsum = nzlistAsum;
  par.isspAy = isspAy;par.nzlistAy = nzlistAy;
  preproctime = cputime - tstart;
   //%
   //%-----------------------------------------
   //% initialization
   //%-----------------------------------------
   //%
  n = ops(C, 'getM');
  AX = AXfun(blk, Avec, permA, X);
  rp = b - AX;
  Rd = ops(C, '-', ops(Z, '+', Atyfun(blk, Avec, permA, isspAy, y)));
  obj = (normb * normC) * [blktrace(blk, C, X),b' * y];
  trXZ = blktrace(blk, X, Z);
  gap = (normb * normC) * trXZ;
  mu = trXZ / n;
  rel_gap = gap / max(1, mean(abs(obj)));
  pri_infeas = norm(rp) / normb2;
  dual_infeas = ops(Rd, 'norm') / normC2;
  infeas_meas = max(pri_infeas, dual_infeas);
  if scale_data
    pri_infeas_org = norm(normA  .* rp) * normb / normb2;
    dual_infeas_org = ops(Rd, 'norm') * normC / normC2;
  end
  pstep = 0;dstep = 0;pred_convg_rate = 1;corr_convg_rate = 1;
  pri_infeas_bad = 0;
  pred_slow = 0;
  corr_slow = 0;
  infeashist = infeas_meas;
  stephist = 0;
  termcode = -6;
  runhist.pobj = obj(1);
  runhist.dobj = obj(2);
  runhist.gap = gap;
  runhist.pinfeas = pri_infeas;
  runhist.dinfeas = dual_infeas;
  runhist.cputime = cputime - tstart;
   //%
   //%-----------------------------------------
   //% display parameters, and initial info
   //%-----------------------------------------
   //%
  fprintf('\n********************************************');
  fprintf('***********************\n');
  fprintf('         Infeasible path-following algorithms');
  fprintf('\n********************************************');
  fprintf('***********************\n');
  fprintf(' version  predcorr  gam  expon  scale_data\n');
  if (vers == 1);
    fprintf('   HKM ');
  elseif (vers == 2);
    fprintf('    NT ');
  end
  fprintf('     %1.0f      %4.3f', predcorr, gam);
  fprintf('   %1.0f        %1.0f    %1.0f\n', expon(vers), scale_data);
  if printyes;
    fprintf('\nit  pstep dstep p_infeas d_infeas  gap')
    fprintf('        obj       cputime\n');
    fprintf('------------------------------------------------');
    fprintf('-------------------\n');
    fprintf('%2.0f  %4.3f %4.3f %2.1e', 0, 0, 0, pri_infeas);
    fprintf(' %2.1e  %2.1e %- 7.6e\n', dual_infeas, gap, mean(obj));
  end
   //%
   //%---------------------------------------------------------------
   //% start main loop
   //%---------------------------------------------------------------
   //%
  pcholtime = 0;dcholtime = 0;predtime = 0;pstep_predtime = 0;
  dstep_predtime = 0;corrtime = 0;pstep_corrtime = 0;dstep_corrtime = 0;
  misctime = 0;
  [Xchol,indef(1)] = blkcholfun(blk, X);
  [Zchol,indef(2)] = blkcholfun(blk, Z);
  if any(indef);
    fprintf('\n Stop: X, Z are not both positive definite');
    termcode = -3;
    return;
  end
   //%
  for iter = 1: maxit;
    update_iter = 0;
    tstart = cputime;
    time = zeros(1, 11);
    time(1) = cputime;
     //%
     //%---------------------------------------------------------------
     //% predictor step.
     //%---------------------------------------------------------------
     //%
    if predcorr;
      sigma = 0;
    else 
      sigma = 1 - 0.9 * min(pstep, dstep);
      if (iter == 1);
        sigma = 0.5;
      end;
    end
    sigmu = sigma * mu;
    invZchol = ops(Zchol, 'inv');
    if (vers == 1);
      [dX,dy,dZ,schur,L,UU,VV,E,SMWmat,hRd] = HKMpred(blk, Avec, par,  ...
                                                     rp, Rd, sigmu, X,  ...
                                                     Z, invZchol);
    elseif (vers == 2);
      [dX,dy,dZ,schur,L,UU,VV,E,SMWmat,hRd] = NTpred(blk, Avec, par,  ...
                                                    rp, Rd, sigmu, X,  ...
                                                    Z, Zchol, invZchol);
    end
     //%
     //%disp('pause 276'); keyboard;
    if (solve_ok <= 0)
      runhist.cputime(iter + 1) = cputime - tstart;
      termcode = -4;
      break;
    end
    clear('Zchol')
    time(2) = cputime;
    predtime = predtime + time(2) - time(1);
     //%
     //%-----------------------------------------
     //% step-lengths for predictor step
     //%-----------------------------------------
     //%
    if (gam == 0);
      gamused = 0.9 + 0.09 * min(pstep, dstep);
    else 
      gamused = gam;
    end
    invXchol = cell(size(blk, 1), 1);Zchol = cell(size(blk, 1), 1);
    [Xstep,Xchol,invXchol] = steplength(blk, X, dX, Xchol, invXchol,  ...
                                       randnstate);
    time(3) = cputime;
    if (Xstep > .99e12) & (blktrace(blk, C, dX) < -1e-3) & (pri_infeas < 1e-3)
      fprintf('\n Predictor: dual seems infeasible \n');
    end
    pstep = min(1, gamused * Xstep);
    Zstep = steplength(blk, Z, dZ, Zchol, invZchol, randnstate);
    time(4) = cputime;
    if (Zstep > .99e12) & (b' * dy > 1e-3) & (dual_infeas < 1e-3)
      fprintf('\n Predictor: primal seems infeasible \n');
    end
    dstep = min(1, gamused * Zstep);
    trXZpred = trXZ + pstep * blktrace(blk, dX, Z) + dstep * blktrace( ...
                                                                    blk,  ...
                                                                    X,  ...
                                                                    dZ) + pstep * dstep * blktrace( ...
                                                                    blk, dX, dZ);
    gappred = (normb * normC) * trXZpred;
    mupred = trXZpred / n;
    mupredhist(iter) = mupred;
    step_pred = min(pstep, dstep);
    pstep_predtime = pstep_predtime + time(3) - time(2);
    dstep_predtime = dstep_predtime + time(4) - time(3);
     //%
     //%-----------------------------------------
     //%  stopping criteria for predictor step.
     //%-----------------------------------------
     //%
    if (pstep < steptol) | (dstep < steptol);
      fprintf('\n Stop: steps in predictor too short:');
      fprintf(' pstep = %3.2e,  dstep = %3.2e\n', pstep, dstep);
      runhist.cputime(iter + 1) = cputime - tstart;
      termcode = -2;
      break;
    end
     //% test for slow progress when mu is small
     //%
    if (iter >= 2);
      idx = [max(2, iter - 5): iter];
      pred_convg_rate = mean(mupredhist(idx)  ./ mupredhist(idx - 1));
      idx = [max(2, iter - 2): iter];
      pred_slow = all(mupredhist(idx)  ./ mupredhist(idx - 1) > 0.4);
    end
    if ~predcorr;
      if (mu < 1e-8 & infeas_meas < 1e-8) & ((mupred / mu > 5 * pred_convg_rate) | (pred_slow));
        fprintf('\n Stop: lack of progress in predictor:');
        fprintf(' mupred/mu = %3.2f, pred_convg_rate = %3.2f\n', mupred / mu,  ...
               pred_convg_rate);
        runhist.cputime(iter + 1) = cputime - tstart;
        termcode = -1;
        break;
      else 
        update_iter = 1;
      end
    end
     //%
     //%---------------------------------------------------------------
     //% corrector step.
     //%---------------------------------------------------------------
     //%
    if (predcorr)
      if (mu > 1e-6)
        if (step_pred < 1 / sqrt(3));
          expon_used = 1;
        else 
          expon_used = max(expon(vers), 3 * step_pred ^ 2);
        end
      else 
        expon_used = max(1, min(expon(vers), 3 * step_pred ^ 2));
      end
      sigma = min(1, (mupred / mu) ^ expon_used);
      sigmu = sigma * mu;
       //%
      if (vers == 1)
        [dX,dy,dZ] = HKMcorr(blk, Avec, par, rp, Rd, sigmu, hRd, dX,  ...
                            dZ, schur, L, UU, VV, E, SMWmat, X, Z);
      elseif (vers == 2)
        [dX,dy,dZ] = NTcorr(blk, Avec, par, rp, Rd, sigmu, hRd, dX, dZ,  ...
                           schur, L, UU, VV, E, SMWmat, X, Z);
      end
      if (solve_ok <= 0)
        runhist.cputime(iter + 1) = cputime - tstart;
        termcode = -4;
        break;
      end
       //XX         clear schur Rd;
      time(5) = cputime;
      corrtime = corrtime + time(5) - time(4);
       //%
       //%-----------------------------------
       //% step-lengths for corrector step
       //%-----------------------------------
       //%
      if (gam == 0);
        gamused = 0.9 + 0.09 * min(pstep, dstep);
      else 
        gamused = gam;
      end
      Xstep = steplength(blk, X, dX, Xchol, invXchol, randnstate);
      time(6) = cputime;
      if (Xstep > .99e12) & (blktrace(blk, C, dX) < -1e-3) & (pri_infeas < 1e-3)
        pstep = Xstep;
        fprintf('\n Corrector: dual seems infeasible \n');
      else 
        pstep = min(1, gamused * Xstep);
      end
      Zstep = steplength(blk, Z, dZ, Zchol, invZchol, randnstate);
      time(7) = cputime;
      if (Zstep > .99e12) & (b' * dy > 1e-3) & (dual_infeas < 1e-3)
        dstep = Zstep;
        fprintf('\n Corrector: primal seems infeasible \n');
      else 
        dstep = min(1, gamused * Zstep);
      end
      trXZcorr = trXZ + pstep * blktrace(blk, dX, Z) + dstep * blktrace( ...
                                                                    blk,  ...
                                                                    X, dZ) + pstep * dstep * blktrace( ...
                                                                    blk, dX, dZ);
      gapcorr = (normb * normC) * trXZcorr;
      mucorr = trXZcorr / n;
      pstep_corrtime = pstep_corrtime + time(6) - time(5);
      dstep_corrtime = dstep_corrtime + time(7) - time(6);
       //%
       //%-----------------------------------------
       //%  stopping criteria for corrector step
       //%-----------------------------------------
       //%
      if (pstep < steptol) | (dstep < steptol);
        fprintf('\n Stop: steps in corrector too short,');
        fprintf('  pstep = %3.2e,  dstep = %3.2e\n', pstep, dstep);
        runhist.cputime(iter + 1) = cputime - tstart;
        termcode = -2;
        break;
      end;
       //% test for slow progress when mu is small
       //%
      if (iter >= 2);
        idx = [max(2, iter - 5): iter];
        corr_convg_rate = mean(runhist.gap(idx)  ./ runhist.gap(idx - 1));
        idx = [max(2, iter - 2): iter];
        corr_slow = all(runhist.gap(idx)  ./ runhist.gap(idx - 1) > 0.7);
      end
      if (mu < 1e-6 & infeas_meas < 1e-6);
        if (mucorr / mu < min(1, 5 * corr_convg_rate) | mucorr / mu < 0.7) & (~corr_slow)
          update_iter = 1;
        else 
          fprintf('\n  lack of progress in corrector:');
          fprintf(' mucorr/mu = %3.2f, corr_convg_rate = %3.2f\n', mucorr / mu,  ...
                 corr_convg_rate);
          fprintf('  Stop: lack of progress in corrector.\n');
          runhist.cputime(iter + 1) = cputime - tstart;
          termcode = -1;
          break;
        end
      else 
        update_iter = 1;
      end
    end
     //%
     //%---------------------------------------------------------------
     //% udpate iterate
     //%---------------------------------------------------------------
     //%
     //XX      clear Xchol Zchol invXchol invZchol;
    indef = [1,1];
    if update_iter
      for t = 1: 5
        [Xchol,indef(1)] = blkcholfun(blk, ops(X, '+', dX, pstep));
        time(8) = cputime;
        if predcorr;
          pcholtime = pcholtime + time(8) - time(7);
        else 
          pcholtime = pcholtime + time(8) - time(4);
        end
        if indef(1) == 0;
          break;
        else 
          pstep = 0.8 * pstep;
        end
      end
      for t = 1: 5
        [Zchol,indef(2)] = blkcholfun(blk, ops(Z, '+', dZ, dstep));
        time(9) = cputime;
        dcholtime = dcholtime + time(9) - time(8);
        if indef(2) == 0;
          break;
        else 
          dstep = 0.8 * dstep;
        end
      end
      if any(indef);
        fprintf('\n Stop: X, Z are not both positive definite');
        termcode = -3;
        break;
      end;
      AXtmp = AX + pstep * AXfun(blk, Avec, permA, dX);
      if (norm(b - AXtmp) / normb2 > max([rel_gap,100 * norm(rp) / normb2, ...
                                         1e-8]))
        fprintf('\n Stop: primal infeasibility has deteriorated too much');
        termcode = -7;
        break;
      end
      X = ops(X, '+', dX, pstep); //XX  clear dX;
      y = y + dstep * dy; //XX clear dy;
      Z = ops(Z, '+', dZ, dstep); //XX clear dZ;
    end
     //%
     //%---------------------------------------------------------------
     //% compute rp, Rd, infeasibities, etc.
     //%---------------------------------------------------------------
     //%
    trXZ = blktrace(blk, X, Z);
    gap = (normb * normC) * trXZ;
    mu = trXZ / n;
    AX = AXfun(blk, Avec, permA, X);
    rp = b - AX;
    ZpATy = ops(Z, '+', Atyfun(blk, Avec, permA, isspAy, y));
    ZpATynorm = ops(ZpATy, 'norm');
    Rd = ops(C, '-', ZpATy);
    clear('ZpATy')
    obj = (normb * normC) * [blktrace(blk, C, X),b' * y];
    rel_gap = gap / max(1, mean(abs(obj)));
    pri_infeas = norm(rp) / normb2;
    dual_infeas = ops(Rd, 'norm') / normC2;
    if scale_data
      pri_infeas_org = norm(normA  .* rp) * normb / normb2;
      dual_infeas_org = ops(Rd, 'norm') * normC / normC2;
    end
    infeas_meas = max(pri_infeas, dual_infeas);
    infeashist(iter + 1) = infeas_meas;
    stephist(iter + 1) = min(pstep, dstep);
    runhist.pobj(iter + 1) = obj(1);
    runhist.dobj(iter + 1) = obj(2);
    runhist.gap(iter + 1) = gap;
    runhist.pinfeas(iter + 1) = pri_infeas;
    runhist.dinfeas(iter + 1) = dual_infeas;
    runhist.cputime(iter + 1) = cputime - tstart;
    time(10) = cputime;
    misctime = misctime + time(10) - time(9);
    if printyes;
      fprintf('%2.0f  %4.3f %4.3f', iter, pstep, dstep);
      fprintf(' %2.1e %2.1e  %2.1e', pri_infeas, dual_infeas, gap);
      fprintf(' %- 7.6e  %3.1f\n', mean(obj), sum(runhist.cputime));
    end
     //%
     //%--------------------------------------------------
     //% check convergence.
     //%--------------------------------------------------
     //%
    if (obj(2) / (normb * normC) > ZpATynorm / max(inftol, 1e-13));
      termcode = 1;
      break;
    end
    if (-obj(1) / (normb * normC) > norm(AX) / max(inftol, 1e-13));
      termcode = 2;
      break;
    end
    if (max(rel_gap, infeas_meas) < gaptol);
      fprintf('\n Stop: max(relative gap, infeasibilities) < %3.2e', gaptol);
      termcode = 0;
      break;
    end
    min_pri_infeas = min(infeashist(1: iter));
    pri_infeas_bad = pri_infeas_bad + (pri_infeas > max(1e-10, min_pri_infeas) & (min_pri_infeas < 1e-2));
    if (infeas_meas < 1e-4 | pri_infeas_bad) & (mu < 1e-3 | rel_gap < 1e-3);
      if (mu < 1e-8)
        idx = [max(1, iter - 1): iter];
      elseif (mu < 1e-4);
        idx = [max(1, iter - 2): iter];
      else 
        idx = [max(1, iter - 3): iter];
      end
      gap_ratio = runhist.gap(idx + 1)  ./ runhist.gap(idx);
      idx2 = [max(1, iter - 4): iter];
      gap_ratio2 = runhist.gap(idx2 + 1)  ./ runhist.gap(idx2);
      gap_slowrate = min(0.8, max(0.6, 1.2 * mean(gap_ratio2)));
      gap_slow = all(gap_ratio > gap_slowrate) & (rel_gap < 1e-3);
      if (max(infeashist) > 1e-4) & (mu < 1e-3);
        step_short = all(stephist([iter: iter + 1]) < 0.1) | (stephist( ...
                                                                    iter + 1) < 0.05);
      else 
         //% if starting point is nearly feasible, do not test for 
         //% short step here. 
        step_short = 0;
      end
      if (rel_gap < infeas_meas) & (mu < 1e-4);
        fprintf('\n Stop: relative gap < infeasibility.');
        termcode = 0;
        break;
      end
      if (gap_slow) | (step_short)
        fprintf('\n Stop: progress is too slow.');
        termcode = -5;
        break;
      end
    end
  end
   //%---------------------------------------------------------------
   //% end of main loop
   //%---------------------------------------------------------------
   //%
  if (termcode == -6);
    fprintf('\n Stop: maximum number of iterations reached.');
  end
   //%
   //%---------------------------------------------------------------
   //% unscale and produce infeasibility certificates if appropriate
   //%---------------------------------------------------------------
   //%
  Anorm = ops(Avec, 'norm');xnorm = ops(X, 'norm');ynorm = norm(y);
  if (termcode <= 0)
    err = max(infeas_meas, rel_gap);
    iflag = 0;
    if (obj(2) > 0),
      homRd = ZpATynorm / (obj(2) / (normb * normC));
      if (homRd < err),
        iflag = 1;
        fprintf('\n pri_inf,dual_inf,rel_gap = %3.2e, %3.2e, %3.2e',  ...
               pri_infeas, dual_infeas, rel_gap);
        termcode = 1;
      end
    elseif (obj(1) < 0),
      homrp = norm(AX) / (-obj(1) / (normb * normC));
      if (homrp < err),
        fprintf('\n pri_inf,dual_inf,rel_gap = %3.2e, %3.2e, %3.2e',  ...
               pri_infeas, dual_infeas, rel_gap);
        iflag = 1;
        termcode = 2;
      end
    end
    if (iflag == 0)
      if (scale_data == 1),
        X = ops(normb, '*', X);y = normC * y  ./ normA;
        Z = ops(normC, '*', Z);
      end
      if (nargout >= 8);
        Xiter = X;yiter = y;Ziter = Z;
      end;
    end
  end
  if (termcode == 1)
    fprintf('\n Stop: primal problem is suspected of being infeasible');
    if (scale_data == 1),
      b = normb * b;b = b  .* normA;y = y  ./ normA;
      X = ops(normb, '*', X);
      if (nargout >= 8);
        yiter = normC * y;Ziter = ops(normC, '*', Z);Xiter = X;
      end
    else 
      if (nargout >= 8);
        Xiter = X;yiter = y;Ziter = Z;
      end;
    end
    rby = 1 / (b' * y);y = rby * y;Z = ops(Z, '*', rby);
    norm_resid = ZpATynorm * rby;
    reldist = ZpATynorm / (Anorm * ynorm);
  end
  if (termcode == 2)
    fprintf('\n Stop: dual problem is suspected of being infeasible');
    if (scale_data == 1),
      C = ops(C, '*', normC);
      y = normC * y  ./ normA;Z = ops(normC, '*', Z);
      if (nargout >= 8);
        Xiter = ops(normb, '*', X);yiter = y;Ziter = Z;
      end
    else 
      if (nargout >= 8);
        Xiter = X;yiter = y;Ziter = Z;
      end;
    end
    tCX = blktrace(blk, C, X);
    X = ops(X, '*', 1 / (-tCX));
    norm_resid = norm(normA  .* AX) / (-tCX);
    reldist = norm(AX) / (Anorm * xnorm);
  end
  if (nargout >= 8)
    [X,Z,Xiter,Ziter] = unperm(blk, permZ, X, Z, Xiter, Ziter);
  else 
    [X,Z] = unperm(blk, permZ, X, Z);
  end
  if ~isempty(indeprows)
    ytmp = zeros(m0, 1);
    ytmp(indeprows) = y;
    y = ytmp;
    if (nargout >= 8)
      ytmp = zeros(m0, 1);
      ytmp(indeprows) = yiter;
      yiter = ytmp;
    end
  end
   //%
   //%-----------------------------------------
   //%  print summary
   //%-----------------------------------------
   //%
  fprintf('\n----------------------------------------------------\n');
  fprintf(' number of iterations   = %2.0f\n', iter);
  totaltime = preproctime + sum(runhist.cputime);
  if (termcode <= 0),
    info = [termcode,iter,gap,pri_infeas,dual_infeas,totaltime];
    fprintf(' primal objective value = %- 9.8e\n', obj(1));
    fprintf(' dual   objective value = %- 9.8e\n', obj(2));
    fprintf(' actual relative gap    = %3.2e\n', -diff(obj) / (1 + mean( ...
                                                                    abs(obj))));
    fprintf(' gap := trace(XZ)       = %3.2e\n', gap);
    fprintf(' relative gap           = %3.2e\n', rel_gap);
    if scale_data
      fprintf(' primal infeasibilities (scaled problem)   = %3.2e\n',  ...
             pri_infeas);
      fprintf(' dual        "        "       "            = %3.2e\n',  ...
             dual_infeas);
      fprintf(' primal infeasibilities (unscaled problem) = %3.2e\n',  ...
             pri_infeas_org);
      fprintf(' dual        "        "       "            = %3.2e\n',  ...
             dual_infeas_org);
    else 
      fprintf(' primal infeasibilities = %3.2e\n', pri_infeas);
      fprintf(' dual   infeasibilities = %3.2e\n', dual_infeas);
    end
  elseif (termcode == 1),
    info = [termcode,iter,gap,norm_resid,dual_infeas,totaltime];
    fprintf(' residual of primal infeasibility      \n')
    fprintf(' certificate (y,Z)      = %3.2e\n', norm_resid);
    fprintf(' reldist to infeas.    <= %3.2e\n', reldist);
  elseif (termcode == 2),
    info = [termcode,iter,gap,pri_infeas,norm_resid,totaltime];
    fprintf(' residual of dual infeasibility        \n')
    fprintf(' certificate X          = %3.2e\n', norm_resid);
    fprintf(' reldist to infeas.    <= %3.2e\n', reldist);
  end
  fprintf(' Total CPU time (secs)  = %3.1f  \n', totaltime);
  fprintf(' CPU time per iteration = %3.1f  \n', totaltime / iter);
  fprintf(' termination code       = %2.0f\n', termcode);
  fprintf('------------------------------------------------');
  fprintf('-------------------\n');
  fprintf(' Percentage of CPU time spent in various parts \n');
  fprintf('------------------------------------------------');
  fprintf('-------------------\n');
  fprintf(' preproc  Xchol\tZchol \tpred\tpred_steplen\tcorr\tcorr_steplen\tmisc\n')
  ttime = [preproctime,pcholtime,dcholtime,predtime,pstep_predtime, ...
          dstep_predtime,corrtime,pstep_corrtime,dstep_corrtime,misctime];
  tt = ttime / sum(ttime) * 100;
  fprintf('   %2.1f    %2.1f\t%2.1f\t%2.1f\t%2.1f\t%2.1f ', tt(1), tt(2),  ...
         tt(3), tt(4), tt(5), tt(6));
  fprintf(' \t%2.1f\t%2.1f\t%2.1f\t%2.1f\n', tt(7), tt(8), tt(9), tt(10));
  fprintf('------------------------------------------------');
  fprintf('-------------------\n');
   //%=============================================================================
endfunction
