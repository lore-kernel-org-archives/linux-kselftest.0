Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278436;
	b=RP6PAnG/Vul9au6KSGezTcVNaJrNG4SZ6uGWS0X3xobCe0yURxJnTvpGxH2GZf4LvCyz
	 rtg5yGoGD4CRuLrFxSBalv38ieJhklQ/LDGPg21wPehWHEpIuafPcr/8NcB2GGsaqhSdv
	 VCZRBoGYUaWSDobJCsPLF2Bwtjm45qUgJSRSRQtleoUaGPBfVelAvInreJXyFchAu3US3
	 kbhkYG2X8ENY2k/Y+RbHAX1kZY6c0RjNhHd2siDCpVh30px9XkiJmfBglzqa4PDwYJgOM
	 pqFn1UO4E/5xD3C2NC5TMShF7gIH0JF3tYd3Y+a//IhFa5Nfhx5Cdj5DlxsMzRxx26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
	b=zAIBAov4ENJqrUjK9sRGhb4BLsqdkd07mnYBoM7Yl4cISWPyfTmKXVC3pWyGuVwY+RqN
	 M4Cbck0IwoMj0/bPxJ2Dj+TSIACDp+XQRPn4GoKP3uvPbDni5b0ja/HJa/BM2gdM///7X
	 yj+WQ9RX4i5hmXOEQP6PI2DYu1TQQv/Q/mExUMJ8NrJaw2FSRAi+Y5FcpVrB5Rggo0Czj
	 3Ehktu+tA87FQSyTif2X4A3dz5ntE7TjS1neEj7x5ot8QhSwrGnAjyK7muRIJH0wemR3w
	 uYGuL4P1Lc94f95Pab3DPymxCgl3LFfx+pUxP2FaMAhnqMDk8NkQ8VCXtui+6Z60cFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maPlSdJT;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3431606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3431606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maPlSdJT
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3885615a12.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278434; x=1798883234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
        b=maPlSdJTC1o29mgHtE4P/thNV32XJcQz2UGHV8SdKWPmSRHnbsZmNkp0yyzujNeYr9
         81l2hcBN7nFMopf5ZjLr7ZbIDH06JPFyp1F/VuUz392iYKhIskfmLZ4q9yLReuU7HjPs
         ZcxhnON5qbNwodl4MD98HX7MZSe1mExktea9jkGSV8NbHvjnQ+iUuoNYnHSshiUF2EoB
         ob0ZV+sT1XOKX/zoyLc3p2Zjsbze5V8gGcI15kkKSwLSr8+C5TnDd5AYj5y0Rpkif4K4
         hhVOPvvA15grJeZ3YFzFTOmHpntpWVl2sUjYgauIOaIX5Bg0wvh6v+BLN6o7c47FsAr/
         8PHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278434; x=1798883234;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
        b=zOx/8PcVDtTFAzy0hvHkoEat9VrfL9JvXcYPJQuTqdXs0L85R1y1BnO2gUH06LdOxJ
         wkWQfsTUu8zQXG6wPBdlwfJANyXApeCCcLRmTBbUCGsgQMqjI5MMuMj5tgCqnVFtjQmg
         mVHzrlrT3g0FDaEYJpUffcIq0AKG8KPWE04GezzFrqRQSa6MD0HrPEDeKpBsYyz8NDW2
         cc9DCYrNdc9AALJIo8+nC8yEhguhcgOnq+7U5UIHn50M4yKV4+29P5vHOsWuNVciv4E6
         EqLBSW8uqkQLDJ90JqK9CFD8jDdy3dfmaW9nCBFPM8OdcMkABr2IDZOGvMV0lyK3ykRR
         SrqQ==
X-Gm-Message-State: AB4q+uEfqgEe+YvpauW5XkigSKMqXIK4JHEpCLRg5jgAL0VFJ168DtAn
	zLnoFRfCyIFMyOl4/SMMOy62nefxct7aaeLzLWXDH5+e3ViNxeVF105Zv/DfI+3dMZbU4A==
X-Gm-Gg: AZFdTZcnfloA1HT/nAHQVq44y1LUlVnn5BCe7FdzdOxckHe5nuHt15Sbywtfx6xyUsk
	IF2wOsi3xclGCd31Pcr/HJnBzaXQN04Y+bGc5Sf9DZGXceKo1N6dF7YOpiE8P2zIWXzqMSltJac
	YEdKojOtgMvFiaHSCuFgZD9XD5rQHAzhR5hzhVle09xjXer/T2zrkO1oCqBibWr5B1jTpG928mK
	10oJYRzdGHfQsC9CRvMjbRy3yzNrbdDOPO9UFFUemotGi2weEqm5D2KDjkGo8ZG/cMCQAGjdwyL
	GrmlOJS71mLZKlMKcn2TObb94WcTvTjOI6jMSjSqCOq1eKJeI4GYj4S2THgWIH5VGHeMd4j1lxc
	i3G4FP+y5yi5jYintTILwyuWOwgNX2kcrQk31frX3EHlXoT4G4NXTMMt6ex9ChVLhgAkUuptvLS
	eRgK/xYp4dx4pExAtc3tPAZUFB5uCBTFjYloXBfEZJcInjViQVMWTFGl/P8RVtplyLVol1yvNF1
	VMri5QcbcHl5FbKieZWsQWze2WQyb4PGynHPOO+E/3i8DTsy/ZC9XgMxtHUfdYvTd59eqNNJ4jU
	vxDcHQy8m1B87ulJP5zAg+sbVcpfeD8T61+APn0QP22csKA0L6QzKnKMciNC7ZE6Vi5ZZn0/GNS
	9Tke7khY4gQVSM9MnOLTxtF3CGdcrPTsscror7yPO4s5+M8OJkQiB8Q==
X-Received: by 2002:a05:6402:1ecf:b0:6d1:e364:414e with SMTP id 4fb4d7f45d1cf-6d2fcc61a03mr7251027a12.4.1798278433688;
        Sat, 26 Dec 2026 01:47:13 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm3781619a12.13.2026.12.26.01.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:13 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, brauner@kernel.org
Subject: Re: [PATCH] selftests/ovl: check child exit status in override_creds tests
Date: Sat, 26 Dec 2026 10:45:13 +0100
Message-ID: <705ecb655c9f428fb5258a83180c8d1e@gmail.com>
In-Reply-To: <20261226045712.123592-1-xqjun0315@gmail.com>
References: <20261226045712.123592-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 26, 2026 at 5:57 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> The override_creds tests run fsconfig() in child processes. Passing
> NULL for the siginfo argument to waitid() discards the exit status,
> so the parent can report success even if a child exits with
> EXIT_FAILURE.
>
> For example, replacing "nooverride_creds" with an invalid option in
> set_override_creds makes the child log "sys_fsconfig should have
> succeeded", but the test still passes.
>
> Use wait_for_pid() as in set_override_creds_invalid to require each
> child to exit normally with status zero before creating the overlay.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Fixes: 96f09432596a ("selftests/ovl: add first selftest for "override_creds"")
> Fixes: a1579f6bf657 ("selftests/ovl: add third selftest for "override_creds"")
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

I also fixed set_override_creds_unmapped_ids in ovl-fixes.

Applied.

Thanks,
Amir.
