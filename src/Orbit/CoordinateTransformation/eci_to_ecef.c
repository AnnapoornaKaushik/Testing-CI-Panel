/*
 * eci_to_ecef.c - MEX function to convert ECI to ECEF coordinates
 *
 * Usage: posECEF = eci_to_ecef(posECI, gmst)
 *   posECI: 3x1 position in ECI (km)
 *   gmst: Greenwich Mean Sidereal Time (radians)
 */

#include "mex.h"
#include <math.h>

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *posECI, gmst;
    double *posECEF;
    double cosG, sinG;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("ECI2ECEF:nrhs", "Two inputs required.");

    posECI = mxGetDoubles(prhs[0]);
    gmst = mxGetScalar(prhs[1]);

    cosG = cos(gmst);
    sinG = sin(gmst);

    plhs[0] = mxCreateDoubleMatrix(3, 1, mxREAL);
    posECEF = mxGetDoubles(plhs[0]);

    posECEF[0] =  posECI[0]*cosG + posECI[1]*sinG;
    posECEF[1] = -posECI[0]*sinG + posECI[1]*cosG;
    posECEF[2] =  posECI[2];
}
