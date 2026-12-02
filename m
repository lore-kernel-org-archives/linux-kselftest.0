Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227724;
	b=EIIqQPIvr/jaFqxuUOG+iSdf4hhJanGO8Hia3gdF1VrxtBAH5B1YED30WXKgv8srkh/D
	 4S5Liu6ciLmpKBIRaoIrANEsI1DaaUG/S0JQm/4nfHIel0BrQutGKry3m7T6u92eZquWC
	 67uT4R9nP/tFXRhxaFfb4lBhG/TT6VhmfAW8Bt37+K94hvAU01bxRafW9IEKP4rneMJpZ
	 P7DYG0RQKVF8qrtc071JJV4BjO++rN1eUHJ+CaiXf/PRk6YjTph1ZdbrW2ThIUjBAe1CE
	 MAUuQ5ttF/lJ6E3xhy4lMpj0NydsliSHIKQRHhnwkW79M/5+c4PuSIsMaSacS2TCMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227724;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=1/PcIJSjSZM3hO+dvhGlEfIi4buvFGEQZgTR7q0rKsM=;
	b=TRl4XxTkXg19CtgII3o5z3G6F5Ag5DsC1zUAa74sRF8MQwGhQ7Mg59eTJ7onvweawBZp
	 mLpwWc4d4H/EdSUPd37IQaKqnJn8lwhKib9JtcKCladMiplqwn1WcmX1cKv4cZWVaFGIz
	 l6odGkvMVln24I+2ULiwRyJpRSDCD8vvPCc82Yryuejndb6DZ94b9XQRJSEVsuam3uAu8
	 MkzFbUM+qK0VrgaYCQDtxaGVQZQOqkxcjl/B3ixeoWbcGSr+6Z0p6ZLNEUyWDZqCatiyX
	 cFKdSVkbAJvS8KChO4DKeX8pmisnWEDxCjnOEsD2QeB4cz79CAD9LA1AbcUOLaGl+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FcACtoMz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JraRK6p1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FcACtoMz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JraRK6p1;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86C606A31A;
	Wed,  2 Dec 2026 16:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F86C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FcACtoMz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JraRK6p1;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FcACtoMz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JraRK6p1
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7289D33687;
	Wed,  2 Dec 2026 16:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227722; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1/PcIJSjSZM3hO+dvhGlEfIi4buvFGEQZgTR7q0rKsM=;
	b=FcACtoMzRdaKv6elhObQzlSANus8TOYrfIh4OAVK92Rh6zGudAITtvxe53MIYu2LQMaiZk
	hDBVAW8BmaSJINvHQF1rw57Gtah9KW46w0FRN85zTH1x5+VCi4HHx2+nNANgUhrcbO3+sE
	8fT0JmrPv8ECzdtj7Es7iYQ/bp/r9Fo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227722;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1/PcIJSjSZM3hO+dvhGlEfIi4buvFGEQZgTR7q0rKsM=;
	b=JraRK6p1jfkz0h10JqCZOzKDEokeARLJI6sEngUeoVIRdApKzc7oaIjI7KVHWG1AUOjCJ6
	4KUWDnCOS0VF+8CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227722; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1/PcIJSjSZM3hO+dvhGlEfIi4buvFGEQZgTR7q0rKsM=;
	b=FcACtoMzRdaKv6elhObQzlSANus8TOYrfIh4OAVK92Rh6zGudAITtvxe53MIYu2LQMaiZk
	hDBVAW8BmaSJINvHQF1rw57Gtah9KW46w0FRN85zTH1x5+VCi4HHx2+nNANgUhrcbO3+sE
	8fT0JmrPv8ECzdtj7Es7iYQ/bp/r9Fo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227722;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1/PcIJSjSZM3hO+dvhGlEfIi4buvFGEQZgTR7q0rKsM=;
	b=JraRK6p1jfkz0h10JqCZOzKDEokeARLJI6sEngUeoVIRdApKzc7oaIjI7KVHWG1AUOjCJ6
	4KUWDnCOS0VF+8CQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 11BC41348F;
	Wed,  2 Dec 2026 16:08:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2KGANIlCEGsjSgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:08:42 +0000
Date: Wed, 02 Dec 2026 17:08:41 +0100
Message-ID: <87bj73wtpy.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ALSA: seq: ump: Fix a program change and test more conversions
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Wed, 02 Dec 2026 08:32:11 +0100,
HyeongJun An wrote:
> 
> While adding tests for the sequencer UMP conversion of program changes,
> SysEx and system messages, I found that a MIDI 2.0 program change with
> a bank reaches a UMP MIDI 1.0 client with the bank LSB still in its
> reserved byte. Patch 1 fixes it.
> 
> Patches 2-4 extend seq-ump-test. The tests cover conversions that
> earlier commits fixed, and reverting any of the commits they name makes
> at least one of them fail. ump_midi2_to_midi1_program in patch 2 also
> needs patch 1. All 38 tests pass on sound/for-next with patch 1, run
> under QEMU.
> 
> Prepared with Claude Code (Claude Opus 5.5).
> 
> HyeongJun An (4):
>   ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
>   selftests/alsa: Test the sequencer UMP bank and program change
>     conversion
>   selftests/alsa: Test the sequencer UMP SysEx conversion
>   selftests/alsa: Test the sequencer UMP system message conversion

Applied to for-next branch.  Thanks.


Takashi
