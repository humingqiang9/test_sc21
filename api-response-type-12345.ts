/**
 * Tipo que representa una respuesta estándar de una API
 */
type ApiResponse<T = any> = {
  /**
   * Indica si la solicitud fue exitosa
   */
  success: boolean;
  
  /**
   * Datos devueltos por la API
   */
  data?: T;
  
  /**
   * Mensaje descriptivo opcional
   */
  message?: string;
  
  /**
   * Código de estado HTTP
   */
  statusCode: number;
  
  /**
   * Marca de tiempo de la respuesta
   */
  timestamp: string;
};

export type { ApiResponse };