declare module '@apiverve/companylogo' {
  export interface companylogoOptions {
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

  export interface companylogoResponse {
    status: string;
    error: string | null;
    data: CompanyLogoData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CompanyLogoData {
      domain:           null | string;
      pageURL:          null | string;
      siteName:         null | string;
      logo:             Logo;
      icons:            Logo[];
      iconCount:        number | null;
      organizationLogo: null;
      socialImage:      null | string;
      themeColor:       null | string;
      manifestURL:      null | string;
  }
  
  interface Logo {
      url:    null | string;
      source: null | string;
      format: Format | null;
      width:  number | null;
      height: number | null;
  }
  
  enum Format {
      PNG = "png",
      SVG = "svg",
  }

  export default class companylogoWrapper {
    constructor(options: companylogoOptions);

    execute(callback: (error: any, data: companylogoResponse | null) => void): Promise<companylogoResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: companylogoResponse | null) => void): Promise<companylogoResponse>;
    execute(query?: Record<string, any>): Promise<companylogoResponse>;
  }
}
