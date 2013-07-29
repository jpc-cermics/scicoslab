/* Include files */
#include "Stateflow_Heating_Controller_sfun.h"
#include "c1_Stateflow_Heating_Controller.h"

/* Type Definitions */

/* Named Constants */

/* Variable Declarations */

/* Variable Definitions */
uint8_T _sfEvent_;
uint32_T _Stateflow_Heating_ControllerMachineNumber_;
real_T _sfTime_;

/* Function Declarations */

/* Function Definitions */
void Stateflow_Heating_Controller_initializer(void)
{
  _sfEvent_ = CALL_EVENT;
}

void Stateflow_Heating_Controller_terminator(void)
{
}

/* SFunction Glue Code */
unsigned int sf_Stateflow_Heating_Controller_method_dispatcher(SimStruct
 *simstructPtr, unsigned int chartFileNumber, int_T method, void *data)
{
  if(chartFileNumber==1) {
    c1_Stateflow_Heating_Controller_method_dispatcher(simstructPtr, method,
     data);
    return 1;
  }
  return 0;
}
unsigned int sf_Stateflow_Heating_Controller_process_check_sum_call( int nlhs,
 mxArray * plhs[], int nrhs, const mxArray * prhs[] )
{
#ifdef MATLAB_MEX_FILE
  char commandName[20];
  if (nrhs<1 || !mxIsChar(prhs[0]) ) return 0;
  /* Possible call to get the checksum */
  mxGetString(prhs[0], commandName,sizeof(commandName)/sizeof(char));
  commandName[(sizeof(commandName)/sizeof(char)-1)] = '\0';
  if(strcmp(commandName,"sf_get_check_sum")) return 0;
  plhs[0] = mxCreateDoubleMatrix( 1,4,mxREAL);
  if(nrhs>1 && mxIsChar(prhs[1])) {
    mxGetString(prhs[1], commandName,sizeof(commandName)/sizeof(char));
    commandName[(sizeof(commandName)/sizeof(char)-1)] = '\0';
    if(!strcmp(commandName,"machine")) {
      ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(3605701733U);
      ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(3050217005U);
      ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(2514395306U);
      ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(85170749U);
    }else if(!strcmp(commandName,"exportedFcn")) {
      ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(0U);
      ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(0U);
      ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(0U);
      ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(0U);
    }else if(!strcmp(commandName,"makefile")) {
      ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(3566298246U);
      ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(1053655554U);
      ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(646310014U);
      ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(3256285202U);
    }else if(nrhs==3 && !strcmp(commandName,"chart")) {
      unsigned int chartFileNumber;
      chartFileNumber = (unsigned int)mxGetScalar(prhs[2]);
      switch(chartFileNumber) {
       case 1:
        {
          extern void sf_c1_Stateflow_Heating_Controller_get_check_sum(mxArray
           *plhs[]);
          sf_c1_Stateflow_Heating_Controller_get_check_sum(plhs);
          break;
        }

       default:
        ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(0.0);
        ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(0.0);
        ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(0.0);
        ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(0.0);
      }
    }else if(!strcmp(commandName,"target")) {
      ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(780355512U);
      ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(3909923754U);
      ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(1213943914U);
      ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(3555828603U);
    }else {
      return 0;
    }
  } else{
    ((real_T *)mxGetPr((plhs[0])))[0] = (real_T)(3257727047U);
    ((real_T *)mxGetPr((plhs[0])))[1] = (real_T)(399706119U);
    ((real_T *)mxGetPr((plhs[0])))[2] = (real_T)(1076604150U);
    ((real_T *)mxGetPr((plhs[0])))[3] = (real_T)(2994439943U);
  }
  return 1;
#else
  return 0;
#endif
}

unsigned int sf_Stateflow_Heating_Controller_autoinheritance_info( int nlhs,
 mxArray * plhs[], int nrhs, const mxArray * prhs[] )
{
#ifdef MATLAB_MEX_FILE
  char commandName[32];
  if (nrhs<2 || !mxIsChar(prhs[0]) ) return 0;
  /* Possible call to get the autoinheritance_info */
  mxGetString(prhs[0], commandName,sizeof(commandName)/sizeof(char));
  commandName[(sizeof(commandName)/sizeof(char)-1)] = '\0';
  if(strcmp(commandName,"get_autoinheritance_info")) return 0;
  {
    unsigned int chartFileNumber;
    chartFileNumber = (unsigned int)mxGetScalar(prhs[1]);
    switch(chartFileNumber) {
     case 1:
      {
        extern mxArray
        *sf_c1_Stateflow_Heating_Controller_get_autoinheritance_info(void);
        plhs[0] = sf_c1_Stateflow_Heating_Controller_get_autoinheritance_info();
        break;
      }

     default:
      plhs[0] = mxCreateDoubleMatrix(0,0,mxREAL);
    }
  }
  return 1;
#else
  return 0;
#endif
}
unsigned int sf_Stateflow_Heating_Controller_get_eml_resolved_functions_info(
 int nlhs, mxArray * plhs[], int nrhs, const mxArray * prhs[] )
{
#ifdef MATLAB_MEX_FILE
  char commandName[64];
  if (nrhs<2 || !mxIsChar(prhs[0])) return 0;
  /* Possible call to get the get_eml_resolved_functions_info */
  mxGetString(prhs[0], commandName,sizeof(commandName)/sizeof(char));
  commandName[(sizeof(commandName)/sizeof(char)-1)] = '\0';
  if(strcmp(commandName,"get_eml_resolved_functions_info")) return 0;
  {
    unsigned int chartFileNumber;
    chartFileNumber = (unsigned int)mxGetScalar(prhs[1]);
    switch(chartFileNumber) {
     case 1:
      {
        extern const mxArray
        *sf_c1_Stateflow_Heating_Controller_get_eml_resolved_functions_info(void);
        mxArray *persistentMxArray = (mxArray
          *)sf_c1_Stateflow_Heating_Controller_get_eml_resolved_functions_info();
        plhs[0] = mxDuplicateArray(persistentMxArray);
        mxDestroyArray(persistentMxArray);
        break;
      }

     default:
      plhs[0] = mxCreateDoubleMatrix(0,0,mxREAL);
    }
  }
  return 1;
#else
  return 0;
#endif
}
void Stateflow_Heating_Controller_debug_initialize(void)
{
  _Stateflow_Heating_ControllerMachineNumber_ =
    sf_debug_initialize_machine("Stateflow_Heating_Controller","sfun",0,1,0,0,0);
  sf_debug_set_machine_event_thresholds(_Stateflow_Heating_ControllerMachineNumber_,0,0);
  sf_debug_set_machine_data_thresholds(_Stateflow_Heating_ControllerMachineNumber_,0);
}

void Stateflow_Heating_Controller_register_exported_symbols(SimStruct* S)
{
}
