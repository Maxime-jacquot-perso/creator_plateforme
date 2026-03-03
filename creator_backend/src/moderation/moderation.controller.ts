import { Controller, Post, Get, Body, Param, Delete } from '@nestjs/common';
import { ModerationService } from './moderation.service';

@Controller('moderation')
export class ModerationController {
    constructor(private readonly moderationService: ModerationService) {}

    @Post('ban/:userId')
    async banUser(
        @Param('userId') userId: string,
        @Body() body: { reason: string; bannedBy: string; bannedUntil?: Date },
    ) {
        return this.moderationService.banUser(userId, body.reason, body.bannedBy, body.bannedUntil);
    }

    @Post('unban/:userId')
    async unbanUser(@Param('userId') userId: string) {
        return this.moderationService.unbanUser(userId);
    }

    @Get('banned')
    async getBannedUsers() {
        return this.moderationService.getBannedUsers();
    }

    @Get('check/:userId')
    async checkUserBan(@Param('userId') userId: string) {
        const isBanned = await this.moderationService.isUserBanned(userId);
        return { isBanned };
    }
}



