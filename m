Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093676;
	b=sGgGFKXGDR4xgVahltIElxjfbqsapvO2qV2NHMOXuGzVlJQ5SFTZQvoqaUfWHrizwyf/
	 EgVGTm3//Ly0/aoIFsYTU8i5Sh/RI7Ct4EOyXgeG/QVjOZrlvITZCoO6d3MOf5if1wLKD
	 r/uW05CYWyOEheoaA5WwcOBFbozPxbFU2g9TFa7WQzW45eiYKhNRKatsOo2zf/XxbvVbf
	 qcDN7Yo3X1R2qe1kqoa3QWB4rFDOYfyhv2fNVVqnykO/NIG68c9Re4kVeJzR/XUaJsJYU
	 yJZm/KkDLjOu/19I9DYymc3DCfrfb/IR2fW/menHYiMEpn/WIE50YOOxr/Hdkfrt/gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
	b=vgBQ4Lryz7Nezs2PZvDuQk9Ls0DXYtDJjRI7f9+lIZxIf8yZjKC3sWRVsLHLUlm+BVDM
	 l93f67IS32wzagb+kNdgQ2592WHlvxB6kenDIODh4VyQKTmHVOcjv8+dEPtsyyuzTv6Sl
	 xZaKuPOD+YvRVTcvxawHnJA/qEpqA0VlWQ4KpVwJicF8L1zOq4nYRg+8VRL0T991+Fe3s
	 sK417hquJd+tqvWR6DtrS0v+cyvcO4gE8JISzOCavGkIIEy+rw4ljoAECsF7Cr9upXifV
	 nJEnKObXkwV5H76ETQehhAtsDlE6xYhRi3alBin5LxhgmTaP6EVAHh8QNdbXh/rHhnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i5/XZMNM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613C0606A320
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 02:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5/XZMNM
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55df91cf1e0so375711cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093675; cv=none;
        d=google.com; s=arc-20260327;
        b=jlq7pSOybBciE8xeqtuEmH+qLvQyZYymF84uFWeqT7cLQBmCWEdwC6XwhDBE0W/1ua
         yLJs8SvhUXsxOftn9z+4Np7tjKHyYFLZTvHmxSqL1H8IS4OuOSJ749XVzU35UOfEYEzh
         fwjfnsF2gJAuyJgrC0JXFZcYat6qe/XtD5cAYHmw98SsTI81Nvm/QPUWAN/U0y6tTjPu
         DncPL7qTwgNLV4YJ/MBs7pwSLOns0Pw566ixG50q5cLNjtT9NAJLJqcnrgsVplAZaA/w
         q5hWHu5jmGtT/56asFt1E1lGzYC8sQ2R7VeQIDO+gzgf5waYdlEBQIJsbr9DJT2HAs19
         2Cow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        fh=T/86feKChVgv3zq9zlLwlN1MpgfFgwMbcxZFYyHsZNE=;
        b=N+t/LQ3hRFeQ7cU45KV0J9bRH4sjCl8LniuFDM3dTYzGW6YsenQrSMUy1eoh1eI7nL
         9ZRys2pwSYBON/vv9phSqAOVO19Yw+ZHyo9W5bfxyrg0PQ/ieJpZ+LuHPAI1VI+EecoV
         c1HL70RbpZQlhwGImtukYE11sIfG+yAHQe10sN0vp7wymVYi/k56YnUKFYZDyt0U+xET
         QndIeENUoCprl33tk9p04C3QhuNNGm6wBqk+Viky6XRnuKGgPZyBmZH8ENsMOkz5UDOH
         jftz8nbBCdNF7LjrxdMCpvhi3Q25I8vuGRq7QnrEhVjT6N5+jdwO3ELCdGDLk9wkooFL
         xFdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796093675; x=1796698475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=i5/XZMNM3xFLjIB/UcMF3Eu4Ljy5kzbVL71BzI8MW8mMP2d48LHbxCFefrYd0ztE/6
         scCmMS3dx2TN9FugpYX/7mYTWxmLhjxLQC3KwlkJTkflr3Iww5yMpfzGUVq4URu9NTdY
         4RyXwe0n0lt/ygsrrKykONFpwmKtOyS/5x2A8sXvq/a31/Q2H9QrBATcLx0+7mJYMsgo
         AYM7itKSIcu9ynawn1RuAGsF4E7x1sKwLeZuvVC2nePbiU5wfProeY+alMXW50VbZ1kz
         0XYfkqCKBUj65D49lUjng5qfwhQaD9tTvL9VCxLFf5SYqjS9G7mDV/eTPvFVwB+ULCq/
         ISvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093675; x=1796698475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=IT6RYO/JKmkjymVpXX2NMt9RD9gmOQpwzYN12hX9YIZRvFAttTexSo9AzhFpnh9/OX
         bcRmCguXB97y6o0wEUTHyzKuW0SjJ2bWTX+BQshSJtyoj8k7JTGxW0zUNa5IA8WcTxwQ
         5vnq5y4cZuFJaHxd0weJjtULKHlk9qMrUnz+eC6SBHZAnqO1umheArtdFwLUJgeHDGj2
         T0pFTl/Ow33XK/N4oNM2JkGEss1r/Nwo98FWMEeGN5l+brcH9AwZ+UuX6POSerjHaZsc
         Y37aKDMVkkIttsILW7/D41qO5I/3TM2NET6Z/VdHl7pZY0sGvwRMot09h000jvp01pYe
         NkUw==
X-Forwarded-Encrypted: i=1; AL+hErERwFf4ZwfMXi6CQAsmhQUTJ60vd2LxiMoFzQNnhRDdCzq96S/qnmYKIURznzyQAdpzHRrULrP8+qSUVAnuDGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z95X88N31UjMV0HeAgvsBEYcKq7lPT7gSUiuS2QV18OJqb0hcqY
	lY3+d/WHG4SidsUBEA8VCRMMzyMPuy4MYdumHTIO2Hq56+jSkPWoP5yJAFYo5qxmlItXwDVxWPW
	x1VNoH55OrAVWlFGzjUsh+PS7x55AEr6gC0ntRbsmVmw7XPNptu236m3e
X-Gm-Gg: AZFdTZc16AraR2i66ULAN6r9g1jZASb2cbOXHAimSQvgs7dCINCXHNuiISyzYcn0aOq
	53eO9TnpZC4UzQcyxcggpOUT5vFyyHDhQw491rQaisCHPbPtmjEFs4bkuqtuPMoC02aG07frV2z
	AZ90PjR/g1yY0C1CdMC+C+UxHaVpkNDyD+c7Aq2BfPDWRiAf9SBvc7UWZ7qIrHADmXta0w5+6R/
	suIZ/NFKCkeCMnpOrxncBJPfFJLlv4zFnMhnHcWcdW9FBzgQbqgSGpZ8s9QVKYiq+uM3uD/F28V
	+IFWdyFMW55+cNiTFYe/zKMEvAscFnCDk4281fdoVnEi2RxvZKjD9KSZUp0Mq8fdLWLmMyrQeMP
	pDsyZG+qW9NK8MAd1B0OLO5X/u68g3mR7uf8=
X-Received: by 2002:a05:622a:4d0a:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55d890114a7mr81502931cf.8.1796093674798; Mon, 30 Nov 2026
 18:54:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103141226.28507-1-sashal@kernel.org>
In-Reply-To: <20261103141226.28507-1-sashal@kernel.org>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 30 Nov 2026 18:54:22 -0800
X-Gm-Features: Aa3M54rf296CiADTp4Usch7sD1gG0-hxjN1qYnWVmpUvs2bTk3hIMIv1XJE8Pk4
Message-ID: <CAEWA0a5W0taFKURfgE74NCP_h1djDqKYccEHOWRgU0ns7Yk2ow@mail.gmail.com>
Subject: Re: [PATCH] selftests/timens: print and parse time_t as long long
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	Nathan Chancellor <nathan@kernel.org>, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 3, 2026 at 6:12=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Several timens tests pass time_t values to printf-style functions with
> %ld or %lu, exec.c reads one with sscanf("%ld"), and exec.c and
> vfork_exec.c take the absolute value of a time_t difference with
> labs(). On 32-bit architectures where the C library uses a 64-bit
> time_t, such as armhf in Debian 13, time_t is a long long and every
> timens test fails to build with -Werror:
>
>   timens.h:72:48: error: format '%ld' expects argument of type 'long int'=
, but argument 5 has type 'time_t' {aka 'long long int'} [-Werror=3Dformat=
=3D]
>
> Clang also rejects the labs() calls with -Wabsolute-value.
>
> Cast the values to long long and print them with %lld, parse the exec
> argument into a long long, and use llabs() as timer.c and timerfd.c
> already do.
>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Andrei Vagin <avagin@google.com>

Thanks,
Andrei
