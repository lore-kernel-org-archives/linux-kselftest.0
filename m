Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719264;
	b=JyQdKljaTWS96tnmzRWy4zZXZL5dDFkHUOwDjNP/I6N1CENmS2fpDEGDRm5R5Ex+liOU
	 shZGuY1uktDBnzCeGCFiKigfkGo6tUhLEzFyex7Vs9dpJLb200LQHO15VXqLBBVHNfo0V
	 HTc05PSbmbNIOu3klwX2BD2bffT8lxHdqVl8KBFMRnyjDwpRufoubxMf+kp79gWF9X1X9
	 yvMkPlB4cKP6LVQv7Q2YjQjwVNTx0UwhB85h/oPV8dOJKVHcf+ux9xNc1CHy9WyyBHmiK
	 smzdKeJ9qXmeR6EPxHQJmPftP3zSSiBQrYepfEAiI1Qg3TzWrvXhrE9QRmahRp/XDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719264;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=o3bP4cxFqrL9063+mmT62JmidaPN2q1qmNTLzRjQtsQ=;
	b=usqC8aRuA3i9SxLZL+9RIBJwSyGRqGs44M1GfurswgxEKnmzpsTwmmJYYNO1T2t50dAA
	 VuVWgFHsAgdVqP6buFM2hdW8/9lvO8XG+f+71X308JKAsX1DLaMWNeGXa/tU6IdnW37ur
	 cXxMY/tq0JOPN9fZ3dPzssEySboiU6u6PfYf0XeJdKHDoKOvtYFMU4ulD4keH4RQvnkzk
	 ZkircoBFpvgoSXE40oshDMzgU1uw78tZ0BA20ob2iXTavGxLPSP2xIprf83eUC4YCGb0L
	 zEeOxfyrdFn70XcCLvKUnK9X8d31qD/LToGsWV23OOY4tgAm5oBqh2f6xAdMX/c3qHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rughgwCq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C+mFpY0I;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rughgwCq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C+mFpY0I;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507E3606A687;
	Tue,  8 Dec 2026 08:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507E3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rughgwCq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C+mFpY0I;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rughgwCq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C+mFpY0I
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 90EF5336D6;
	Tue,  8 Dec 2026 08:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719262; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o3bP4cxFqrL9063+mmT62JmidaPN2q1qmNTLzRjQtsQ=;
	b=rughgwCq09jzEQ+h2tjNuu1rHegpiIp8ZobsKAJ/Dm8sFEwHB5ERLBrl7NQIGOzMEHke7m
	YWU8icBoc5JX00BUSbLm3BIRR7y1MjKSmR4LenpbRF10uqW7HkR0SRipD/tlfn7f3YPRol
	LkYs2/+omfBEiO1K1FsnYMt0EmQ5JDU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719262;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o3bP4cxFqrL9063+mmT62JmidaPN2q1qmNTLzRjQtsQ=;
	b=C+mFpY0IOPuBQpgzrPuCQ0DLxLd3NOmDu53DxaWYrTfN7JuOe6VDWYKHXABPNkX4yurrpT
	sNyVUt3I9LPLt7AA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796719262; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o3bP4cxFqrL9063+mmT62JmidaPN2q1qmNTLzRjQtsQ=;
	b=rughgwCq09jzEQ+h2tjNuu1rHegpiIp8ZobsKAJ/Dm8sFEwHB5ERLBrl7NQIGOzMEHke7m
	YWU8icBoc5JX00BUSbLm3BIRR7y1MjKSmR4LenpbRF10uqW7HkR0SRipD/tlfn7f3YPRol
	LkYs2/+omfBEiO1K1FsnYMt0EmQ5JDU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796719262;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o3bP4cxFqrL9063+mmT62JmidaPN2q1qmNTLzRjQtsQ=;
	b=C+mFpY0IOPuBQpgzrPuCQ0DLxLd3NOmDu53DxaWYrTfN7JuOe6VDWYKHXABPNkX4yurrpT
	sNyVUt3I9LPLt7AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2260F134C6;
	Tue,  8 Dec 2026 08:41:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MEPWOp3CF2uzMQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:41:02 +0000
Date: Tue, 08 Dec 2026 09:41:01 +0100
Message-ID: <87cxrcp3ky.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: tiwai@suse.com,
	broonie@kernel.org,
	perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	ben.copeland@linaro.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/alsa: Let the pcmtest test run on kselftest kernels
In-Reply-To: <20261208000712.1300358-1-sammiee5311@gmail.com>
References: <20261128065228.3628550-1-sammiee5311@gmail.com>
	<20261208000712.1300358-1-sammiee5311@gmail.com>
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
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,kernel.org,perex.cz,gmail.com,linaro.org,vger.kernel.org];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 08 Dec 2026 01:07:12 +0100,
HyeongJun An wrote:
> 
> Hi Takashi,
> 
> Gentle ping on this series. It has Mark's Reviewed-by. With it, CI
> kernels also build CONFIG_SND_SEQ_UMP, so seq-ump-test stops skipping
> there.

Now applied to for-next branch.  Thanks.


Takashi
