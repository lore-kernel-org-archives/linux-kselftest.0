Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798442280;
	b=eDiVOEbR4OQPz0fASBohqLVs337zlB8LoMIneF4EhROJwgZT1GoQ+z9kR/IslCg93SZI
	 ijzGIa1piBD6bLwmhJOJ3mqjpXPD1yUR7xVo2bUSSTWJTBI5ICmPsSYhqO6tJcu8ukSwR
	 a1tIgMkqpPT06qiHu23aje87TPnJYR8/ZCUn2NDIAjwHNu6DSD5om//4y/MDN8wXkv8+1
	 KwYRRUOygGSsncaD0vIRMopVpf88uV6dBWHZuXhZDYPRWof6ujW4k6aAv33yuCEX73YAy
	 E63i8m9YcqSRsD+MaNZ+poe+L7X4+VmB5TLi8+yho5MR/JSx3ezgDfXrwS/I4kVPEvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
	b=CSvGSzRXqlzmViJE6SUdXuF0dSr2JsylZkQ9GywHfZR+hzS/knEjpXdx5DS8v/D4VQeu
	 h9lvrTmhRGx0/CXPMc1aq9wrlEV+ab/KcfRzO9dbYNkh5Bkmz3YePUj4KJR9IJSAqIdLi
	 LQ+AdV0vgKmeEHVTn2TCzXNxl6m9h0h1m6LNE4/nrvC5Shu8pGF5B+gEaAMcBh369Z8Tg
	 ixOLsC2Tf6FaWk+9eipTL1uGBrDCdn3TnWJ25KOe9FWolr4pm3hKPvwTbEiYUPT/DeLaE
	 aMwwx304HX9ISS5/BDetdb3i3hahguCTMNOA0lP2Xyui/s1VVf75LGXVsEeZ7wfVZxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehnYBvZR;
	arc=fail smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347D9606A682
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 07:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347D9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehnYBvZR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so4499179d50.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 23:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442279; cv=none;
        d=google.com; s=arc-20260327;
        b=mJ51PoGMBuWf2XYFbQVvJLfipd67IZBq14j3eDkoEeraghLq1LYaM94v0I5x3jLiAe
         ++KtBX+e8EIw8lF+pJH8qLvAXZBBfGPeYpbc65hkW5TB1QDQ9YwAmmkjkHzfGt6WdGRv
         BWh36I0IK6KepWauC+sNDtj/2y/yUiNLqWwcJh5401M6Adkwj7572Owet7QyOSno2xQt
         5/r71WQaHAQC4/A2+1Qmm9+a8aDWP0oGwpOxnwMH40CFSN+ZO5qDgUi60ioOteBgtuuA
         kyrxfp5lgBSuNZ690TyXypoXkSty/O9ur9ytIv+k5enpltbLJZBYVHBzLiiATh/JUSqt
         aFVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        fh=CP9ulwWTeD3b8a6QwMIu9BaWSI1KpksD/ylaly+Rawk=;
        b=kJnFeZaLEhgLIMvlATakMMAij4b03PkWuUgdUjx4SkMwLQ9IUMquAjwkYB7EcV+2zO
         ZqOKFwnUCe40tsBOsDeXbdbuqYcmwtq+kxHfYpsEGiAn6cMQGPG0xNC7qLxg52PRWAVg
         kLsgvUpY1iMsZgvRyNTYdl3Pk1mHON/3AHI8mPA5SAQTr4deQeo/pYwAFORCjvAzZCXU
         XJQZO9xnC3b1JrMyWsRx3LMAaG3++n8Q12FkujY5qV0/XAc8bVrGpf83g7lBrlCwVBb4
         SG7iSCHriG86DoDu7YmnBzOqobE/Z/3WpYMLX1TDvLqOkMp35ePugC/mv2Jaw1O8jdJj
         udPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442279; x=1799047079; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        b=ehnYBvZRfsVt27z0ZywFx1/6cQs4eTxTM8lFcYIEJw5EcxyV//Pd4rnOeoYFyvMUWi
         bkxzTlw8h64WvmaxzkXc+PDDIHRWbY2Nzq/IF2l0wsVku1YgMSwNIsyf//3u2fdC9haP
         hKPC6O/ugNfV2A9/y2nzqsDA2ItWJKHPaujc7+UPbqFEqCipDOdqGpyrgtWZjqA3Tn8X
         UOB9+NhGVDj2qjWDfjWA9TMaEiTY6b4OarCchSSqytRSKkxlUKKp2rilJol7lx/Jl2BE
         ynNUQomfYWZ4Je6zSkhCgbzZ6tqcWPx6p4KCGdPjYHZCMelvDCegH8qpwloCenzjtPBY
         eDjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442279; x=1799047079;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dTz1F9hbx6lJYpp1WfHc62QAU+oAjWHhNUbyokEF1e8=;
        b=FaPrfwJFxwysX/sG8//GfzSSfkLzaVV4iajnvomGfzbegruBB/OxOicnzvums+C90C
         qgrD9EiEK3xJMPWYkwNuYu77qP+VqD02AtRhuoYDxiAGRQze5ym0xj12MhmgFS1Oi2LO
         F7hgeEQuV/+0jVKaBnTKJfoCF33UyzTmMCeCo1Uf1lq5Zp/7Je6fgSwIllfwHgfWG2qc
         nIAR/xKvsFSEDcRkXApHvm1k75iuF5UHnWdXnS0/tln1iJM4tEG5kekyycK9TAnHj/x7
         E9T2TPtjAvx0GCvoJ5n2N07TV5PZoftwwFwJDKclaJCXRXBLthNdJaoZWkLKb2RODgrw
         AgcA==
X-Forwarded-Encrypted: i=1; AL+hErHEGEmn43N5REdVBkrKJFrQ7QyNiXJv/AlKk9UakDTlfygXYK1tPvtItrSMg6zU/XmL0JAK4gQOFvBOgDaqiSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG6C+HD0Nu8rQAN9adEVKTRDdrqZsncTvMb+CQ/eXLK7oYC04w
	DUlKJUqpJf4EFss0pswj03xREsq8byOk0OQk84UYM0Pqxf6Y+pbUlirPALxXrgaMd54iL5+B5NA
	GsY2rz9YDvNiDaa1D0JYQMdggOU/irUU=
X-Gm-Gg: AZFdTZfrG2KSmnzfjxbaVrg1J5KzOQkI29CBdh6eM1TYRHyN6mmsqnbTyPOdz9KIl1B
	PqcbsauOSicUSzm/8qxXHXJrC3ruvZwC/s+JssFqqeC9+wu7vG1CM9mM2JtFvf3gQgH9tz2sWw7
	UoatqnaUIqGYBmU1ivgH1ZV0Tt7rZ61BdK2m1SMrMqRerpj4DwhIEqmhwT4DbgDyBGIvyWAbVDX
	y+vUMGCql024JgOoj3MJ4chrYN3cX6b4DD7V8K4XpA9BjubvbccdJ5pzOPwRcIOvkoRc/pj8sX0
	fwSnmXcqCW3k/1HdrrvpDty5zeYs/Pvru53cocEZdf6u1Vz4Gut/uQMrzZmIkQbzifMpNwyla7N
	5yuT6Bsu5A26S1zN34pWUGG+WZolADDT+AeXZzUiOgq6Ibrc0Rz5Kxr8MbPE+/ROTNAeHfHIY7D
	9gkECbRthXmyyQh3hxRzw8NpHsj5hjGKahUEH3OzSwcjamARgBpCz5qNc0yVZ/kCqd5dosaQp47
	Cb7Z+yUf8fdtBxaZMsdvKWWGpVpCQzlV4gj
X-Received: by 2002:a05:690e:1349:b0:67d:e9c9:8e1f with SMTP id
 956f58d0204a3-6820ebc1834mr4927670d50.96.1798442279140; Sun, 27 Dec 2026
 23:17:59 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayx9Xleg8a1r-CaI@fedora> <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora> <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
 <azG1oSQahBmPV0GE@fedora>
In-Reply-To: <azG1oSQahBmPV0GE@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 15:17:48 +0800
X-Gm-Features: Aa3M54ryo4eEvxRSrP3fuGTJdqQ5hEMuav-o45OPU9cWmIA-gLixiHe36J6mfz4
Message-ID: <CABgadCtm0EpGAXfBWpZxM=VYYsaWoNET6hQFJKaejPda_KBq8w@mail.gmail.com>
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin,

Thanks for clarifying. I'll address both exit-status cases in v3 so that
an earlier verifier failure takes precedence over a later setup abort
or a request to print help. I'll keep the pre-existing issues separate.

I reproduced both cases on v2 with mocked setup and external commands.
I haven't run the live namespace tests yet.

Best regards,
Qipeng Ding

pw-bot: cr


On Mon, 28 Dec 2026 09:04:33 +0800, Hangbin Liu <hangbin.liu@linux.dev> wrote:
> Hi Qipeng,
> On Thu, Dec 24, 2026 at 06:52:11PM +0900, qipeng ding wrote:
> > On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> > > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> >
> > Thank you for the review, Hangbin.
> >
> > I also looked into the two medium-severity findings in Sashiko's
> > review of v1. I reproduced both on v2 using the actual test script
> > with mocked namespace setup and external commands:
> >
> > - With -t 'arp help', the script can return 0 after a verifier failure.
> > - A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
> >   earlier failure.
> >
> > v2 fixes the original false pass when the test cases complete
> > normally. A candidate EXIT trap preserving an already-recorded
> > ksft_fail produced the expected exit statuses in seven isolated
> > checks. I have not run live namespace tests.
> >
> > I also checked the v6.1 and v6.6 release tags. Their versions of the
> > script lack the lib.sh prerequisites, so a backport would need
> > adaptation.
> >
> > Since v2 already has your Reviewed-by, I would prefer to address
> > these remaining exit-status edge cases in a separate follow-up,
> > unless you would prefer a v3.
>
> For pre-existing issues not introduced by this patch, I agree to fix them
> in a separate patch. For the two medium issues reported by Sashiko against
> this patch, I think we should fix them here.
>
> Thanks
> Hangbin
