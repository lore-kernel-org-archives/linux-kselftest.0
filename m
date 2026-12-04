Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374809;
	b=X5YhdrzYIJAlpQDDltHu8uW72IxyGtQeHSkureNK1oOXEZ7yqUm6um1WBGwLNfI0TeP+
	 MLiO6Ovg5+KdXfaDaCHyZzeTlRPvQ+xMydDxTtjZnH/IWWL+8rTE4zmJ0VX88A5uYhBH7
	 bEa2jMtudrR0OrCoZyajNV1YwKke3Xvd4Rs9CcZ7hzMpZPm1gHKWdf18GNwZz0jzao5/H
	 ul1nQtDgjFBPiRwwonDRBMxNaCi7nOaBZdgT+t+0minLU02X0Yu1Q0wBQL5wtfun8wicc
	 KByMcyEngkR8/TGl3otAyLaqt9f/vau4fXmsZ+d1YaDDUpn8C5HIG63OHcR8ptiRUYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
	b=LNc5a3r1LOwlKvV+pROW6RSnpfn5Pg3yx2KEx+Wkdgy3embbc4wFsJfTuRs+UuaSrUcz
	 GBv5BRj/SMnMWBJbwyV9gmmartsfVNylkaQYZ5aN1RqxFnx9OUlPEdUclxbVQz5b+vKlB
	 3XViqqfNEr86FboN3YR8AVrTI4SRum2g6drzQPG6f3pdb6FcmWf+/GJagaB9wvHSKj+3g
	 06WlhOBW3JhbdBFgSsvHkA7S6mtGJac006yzfj7Wgf7K75y8rHHbUAhnaFSiKCiSirAgi
	 yVsx+VnNFAiWC/giD1zRRrbpq30VmGgNanEovoKFp1HoqKg4uLntsghn1u+IGemegrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Ci/H6mA7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BC606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci/H6mA7
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6616e87.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:00:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374807; cv=none;
        d=google.com; s=arc-20260327;
        b=cioSzJO373RZxjN8hrVP/v7YMj3U6IOKceC4qeAVhGf/2XSM7GIMDszDPbrn4v/K3C
         oDgp3g2auGHUFErS9gipJ627Ak8gfOzeSCKwhZ3tyuWnBO92GOKnugOLWec7GJjiNBoS
         fgLWKoh8WhcUnbDypFLtApnApeSdlJzJsdIYwPG8JSrBM9Sbd8lcs9ahXtoJavZNMMqM
         TrpAeXeEhxA2WvwpjY+JzU9Q7X+WRi7sh/05ptioIVU2bXhBqjuqzZOGCJH+KduPbMaV
         OQTc6p1pQnn+/LXsf+qFRHVUQbQUQEO2QZg/8ezRftLmlXGczi3oY/Z5iSimnVV/lH8k
         W4lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        fh=G6eIxbIJcscXbdcYE4KZytnRr6uPyWQGyiH0kTvE5CQ=;
        b=LLjt8Bi2eAD8Fv0znWJfyUzVsR08mVJEqZIKolX9ag3zod5aQG5/0IVjc5ks/7oA3t
         MdU8DPxIDjGrWh364xhOi+t5VhGRWWYmgYh+URamU7JA7tmp/ur380Kzl8ShII/KikM5
         McZ+yvFQHEKth13X97LOg4+kygbX3Alh3TJAnIbj3njWhot4Yr1Xs/XE3R/Dex/CKGtr
         8o3kO39azrv2ZbmaMr0kF+5k68oNnJFFEq3OatbRkoPu87EgVKP1rOX0cY8NyOOdEkDA
         ZWsVz5VushY/f2o9yGO7qYcfEO2WVMtBNJ0CQ3L5yqXBn/PvIzScWk0imnbseVBRBUqw
         mZ4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796374807; x=1796979607; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        b=Ci/H6mA7N/cCLzrYp9MAs7OuT+VcAlqwhdr8IY96xww9RsgGGC3NjcEEChFxJOvDMa
         lhQifJ5yv010N67LBtuyL96dO6uycyfNaAvl9ieZpBDvhrNQ3jnNZtmIWSOLp/z4wD7+
         IetDm3YtykE+UIWS8ZR+FreorlXwHxOMzWkV6GRNSisGAb9yIvxeQKfg95s+96Oe0ny7
         +hxce9GMlBVwb5Iu3t9+kdHdCZ95SSCry7eAMPVFgSJDgdzQafKnlRlSVmBYeTvLHlqh
         NMYNiJRB+6XZEV2RtUXT9+D8VY2Ejul+/15khXMBCymNr+Qu7Nu53sX5NBs192tfGh++
         aPTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374807; x=1796979607;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ycwxacshsyk+Leh5BblNfEGM2TkCcuYU2ACLIhzW14=;
        b=fcp0YDitGlCC0tthW3a6HZXHuPeHicG79yEfdRTCKpG0DTWunSks4WV+Iq4YszIuiR
         N+hs4jKA7g0XNsmi9yJCI7oTtnrA7lVKSpDKjt6lbCwPYrFVRdkXkEa52b4tsnBo0S8c
         tEVyPP8/2Lh0geKyNivVV23H2Ulvuuez18a40WOU/yGutGVtsoIDadHgaKCpC4IPwQGi
         4RXrNGExhg7CvqIpcZl7ZrgypaSfENAUFona3mGtrvL4TfhqU8+32q3lswmBR9c7BM7o
         ysYeLzWIMn/Ah0H3ogxNUk535D06juuwStvRXX3Z5gbUvRwlUtIngbd1N/iwEsP8YfyF
         2iFA==
X-Forwarded-Encrypted: i=1; AL+hErGsyxY13GRUxVQQIIJS8v4A4QxltIyXVJQf9liJUdyFgKMKSfVL8SwNrb1psuWVWr7VnPvKJ2SaSceROjE0fq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+P7J/xRzDtPXk34Ua+mUWJwGEP+M6RGxYjVg3bR1lI6cbpeIHZ
	sK8nxUZwdkoMrRuQD9ZD1+YTFatr5BNsWmvwbcjhAFQIK7aPTWYFVZFvx3Vypu3hEnQEomqnwSC
	DLLqd9e4Gp3p0t7phgMhaf9zb6/kQYCI6q+/ZJovJPcRUWI8t5PwC/2/VKSg=
X-Gm-Gg: AZFdTZeJOFzKrVM6Ll93uv90dPr9s7SE4ehPA4rTMTRO9Y8i2/do7UB8c4yYTER9IcB
	820XU9Dx71QyuK2a1XkS7tsx0rAxWK1f1baIpOaCL26ZtSVFnRSHPwZaRZohyEQ2b3UdMTx8vvn
	dNSRWhr/D9DtHqphNJ2oV0a+W8dHUxFCl2rGvrgDZAltZaQ6d1dLXGUdmSSZrdRVpNmKwT4bgqr
	H/Zq9KtDaaE+JXQAoseC6yqw2CHwnO6UjdZxKQTuIsjErGQaLwZQV8DOS9S9Xpm+ZdQU4n7Iadd
	sTgU15yz4+E8oBiv02JyGh0gqI5uXstU65UtzlO5hr40gIHOfLqbShcrIRbVK84mpoJ7MOI7OtN
	DSv9LzEd97lXAOgIJgbSOhILdeJ2P38H4XDGATAvon+fFc1XlYOyCrYr7ETx9LVNPNS/9N6Rqo0
	1yslB6s1s61iXxr+4X2uJuw+CL9n4V6GId4X5CXrzQ8GX1V+nd
X-Received: by 2002:a05:6512:3d0e:b0:5c3:8558:3081 with SMTP id
 2adb3069b0e04-5c385583645mr34246e87.28.1796374806920; Fri, 04 Dec 2026
 01:00:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102095003.2940560-1-fuad.tabba@linux.dev>
In-Reply-To: <20261102095003.2940560-1-fuad.tabba@linux.dev>
From: Fuad Tabba <tabba@google.com>
Date: Fri, 4 Dec 2026 08:59:30 +0000
X-Gm-Features: Aa3M54rin5AhQkwdAeKaKnbxXvr_puI-_gCy-_hPm-pcNcLgr8Giqnqf4txwLMk
Message-ID: <CA+EHjTzecqTPLYbJk=+OJg24zC6fDOeommawGeTeGGBuYtO-gQ@mail.gmail.com>
Subject: Re: [PATCH] selftests: breakpoints: Ignore breakpoint_test_arm64
To: shuah@kernel.org, linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Shuah,

On Mon, 02 Nov 2026 09:50:03 +0000, Fuad Tabba <fuad.tabba@linux.dev> wrote:
> The arm64 build target was added without a matching .gitignore entry,
> so a build leaves breakpoint_test_arm64 showing up as untracked.

Gentle ping on this one. Could you take a look when you get a chance?

Cheers,
/fuad
