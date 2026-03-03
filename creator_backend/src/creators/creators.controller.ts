import { Controller, Get, Param, Query, NotFoundException } from '@nestjs/common';
import { CreatorsService } from './creators.service';

@Controller('creators')
export class CreatorsController {
    constructor(private readonly creatorsService: CreatorsService) {}

    @Get(':id')
    async getCreator(@Param('id') id: string) {
        const creator = await this.creatorsService.getCreator(id);
        if (!creator) {
            throw new NotFoundException('Créateur non trouvé');
        }
        return creator;
    }

    @Get()
    async getFeaturedCreators(@Query('search') search?: string) {
        if (search) {
            return this.creatorsService.searchCreatorsByUsername(search);
        }
        return this.creatorsService.getFeaturedCreators();
    }
}



