export class Project {
  constructor(
    public id: string,
    public code: string,
    public name: string,
    public description?: string,
    public client?: string,
    public startDate?: Date,
    public endDate?: Date,
    public status: string = 'PLANNED',
    public budget?: number,
  ) {}
}
