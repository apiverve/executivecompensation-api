declare module '@apiverve/executivecompensation' {
  export interface executivecompensationOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface executivecompensationResponse {
    status: string;
    error: string | null;
    data: ExecutiveCompensationData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface ExecutiveCompensationData {
      ticker:           null | string;
      cik:              number | null;
      company:          null | string;
      yearsAvailable:   number | null;
      yearsReturned:    number | null;
      latestFiscalYear: number | null;
      years:            Year[];
  }
  
  interface Year {
      fiscalYear:                              number | null;
      fiscalYearEnd:                           Date | null;
      ceoTotalCompensation:                    number | null;
      ceoCompensationActuallyPaid:             number | null;
      ceoActuallyPaidToTotalRatio:             number | null;
      otherNeoAverageTotalCompensation:        number | null;
      otherNeoAverageCompensationActuallyPaid: number | null;
      ceoPayMultipleOfOtherNeos:               number | null;
      totalShareholderReturn:                  number | null;
      peerGroupTotalShareholderReturn:         number | null;
      filingURL:                               null | string;
  }

  export default class executivecompensationWrapper {
    constructor(options: executivecompensationOptions);

    execute(callback: (error: any, data: executivecompensationResponse | null) => void): Promise<executivecompensationResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: executivecompensationResponse | null) => void): Promise<executivecompensationResponse>;
    execute(query?: Record<string, any>): Promise<executivecompensationResponse>;
  }
}
