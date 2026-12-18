Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632544;
	b=qTsGjSfILCeDqHVbwIkzstQRrDywmIGMHtwXMgOQDQ8DrqayHrKl9qE4Xot77QIR/Ac0
	 h3uh8jyqHZKaGzY6xDMZ9xJ8cgds6CpJZDw2NaWLo3MlUIoVy8g7ZoW+c03EDtODdXtz2
	 Fp98etjqSY4FSSVFLXwAZzUkCXLZArewZtIsHOkxoyo2VZMTaSkDlfxca/2ftmlCflNyH
	 vzSd0DQSmiwvoTT4Kx4OSMFthwyXVGZ8JUqTvWlFFAPJPYjATL+dbHdfi7m59npITYMmJ
	 DHGK5f/3SjnB2RDQAoOPaiHNuim0EBTXY9UtUCqZMCoBS5SEfA2uAkddlSn6hKFN4rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
	b=s2h4vVOwSxRsgg/paqpwDaPwiwYHaLXfimAQ6d0Cv4OQ8DwppL+RyQ5CUbjS19Doo0bE
	 m7xK0+srjJC0m9o9dA4TvNnohKdBS3StLmrfAAOZIkhqtWNT6e+A8S665sg4HVyoPQjxd
	 xy5Js2HMHoi+k+6Hf7aYweAGdL5hb/Q7CjreuRckeZoz7/e8+N9jkeJK4SxKAv4j6b0R1
	 L9N+ZuALnGhlauF+DuN4FNQtDt7zRjmHg+MFyl08il5MlOcY67NJhtEBtOdfML61sF1cl
	 lItg66ajUWaKVICnD3RFPPKFTjlBM/t8XEs9EkIyz0JRTEmLedjHgfuhA9wz1ZDdiow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4197606A331
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4197606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-5844739439dso73427b6e.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:22:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632543; cv=none;
        d=google.com; s=arc-20260327;
        b=Itikz6xILdTbvz857/t14L0i/PU9H1L7h/hiym4KXQQsfiW76DJlJIb/hVKlTut/vF
         W+ymeH1rrTvJisWVF1ZkwvO9aP2EHPL7+YHlZsYaWmTFsJH0JZUhSQPWI/ysypRvNvvp
         7EQqSLVWWjPDWbgEZTbBbyEi4ygmQLyWoEr/yB9dbF64WdpGPqLY4zSDNtRcUOdNkMKO
         FncTynYry/8XbppyoW6yoXz30B0P2ITQmRnbXE+75jyHPURCa4Q4iu127QsWqhW1+O7M
         6DNF4uyxZ6gSJI5ILm+0mjqwRPvmSndqPCshfa3jmEiwCOSKmscGFXL08SBgY2JdsutU
         j9GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        fh=sj8QwZBarQQCVWiAFyl6jm9gj8i5bKcUEyc8CvmAB0M=;
        b=Prg62+0/vNvoUvk0xZ0tN/hz5MvDq9jjsxw3nnNJVNCa+biaprEvIdpjMEupBJ4jUW
         Gb363GB44gahEoCKCTHd2lGocyBv8N60HETSfPvXIIcRx4gX0At9aMCgL2w/3tdNK8JI
         aAeQ5U1x4zYmQRptYc+8BhKhvw5jB1ztHQyOOrPA8JEp34TtnD+e8A66CQs7UUQCAgDn
         1PLBZ3xWrSJ3N8ptCV4N0CpEPBXjTTcCHWif8HrwvTrXrR8IuLYqwlN/MhyxYE0U5Czw
         VIT+wlgRlO11nJB/LtGC/cIaP2Asb4G8znJex8CQ2gIWMxI8tAsnQUhqSmQ348zHkcYp
         yahA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632543; x=1798237343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=HLIY4EC516/RmXEYoZvThAEWpdeYm1jmCiY0L1+MRKUCKrhUQQw0us4PX/1zleTrtl
         b6UH7lW/8IMgsHNJeDbDnOfz17ZtiA7oP9I9IGB0CpBH+bfLhwK3D9SVjYCsx4rEzIJ5
         bWtmxZHh/gb7KEJzyJy+qkQ9cvqHg/174qGNA2rm0dOckSAoDmTVP6W0dY5CflvbC9FW
         gO+JS/UfPxrczhveQJu0AHlWP6G5I4+vyS81fC+vFS6jwyUXtOI5q/FSPDpapLCTxAve
         XeuH6iIok40aRN/TCnUz8ux5YzDcQbBAPQ6ole/aQVydUAHLgcqKSzq4Lndk4NQfGTDN
         ss9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632543; x=1798237343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=RahdWU1bItOLzKWlnO4AP6CUn1sNUdmG6e9eMGByiRXMwheUs7daNaXx3CYNrbqn2c
         DRwQV5x7pReSIO+hJi1PxdVQ5k6y8regsSRgnX/cey26YVbklkNcT+slW/xMTJJ5Ygtb
         4JXQTFMdxGyesjPW+vfQC4+EHY6WGqOp5r7HYUAlMSqiEBjkythZaaGSuEa7PI5xrC8j
         wCYRCs8BskhiIXNZ+iDYoH38OUKcwbxQL6kXyu7xaVf4PX9h3W+bbxOekLoyh3i5h3qc
         bs4zNXfaw3RAud3coV4Q4PG4QsSvjLYMmihgqL8RX07LS4EHD1zv0QFq6LsNeII7EkPy
         YxlA==
X-Forwarded-Encrypted: i=1; AL+hErHpscWv8HMsvZeqxlWSlUARGheI7gwTxMCHmtLxHCD30UYN37er82lPv/szfrV+I4KTNebgdbdZKfwzLK+HXhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTSxidt5Suf5cD+fNIkPzomyJMnUjuVQEWmYfkXjSdMdvz23sO
	ZMGGz+B+sU/YWY4aTuwxdeohzY+WvIi3IoFKX3TIIV8J1pFF90SUF3oZYr0raTk8QLmwa1Ta0sz
	h6jLbpI1GoTWZ7ldFqkK8ruElxw14Ue0=
X-Gm-Gg: AZFdTZdqwrPH6wTD4ZUVxPUc1N+7cIfVCPQMt3FasG+RN6BDG8wiXuEdxuPWRBDhFBy
	FQQs6pzTv83ktCU9Q7sQApJlvMcmBG1m4Hiph3xTicbY7LXzqeYByz3YqEXzimzcLFhsBws2APM
	Or5dBp99ZIdZSSZLP27V5bUeHXbbxuEymBEVsMV2SjKE/QM1xCxB6JoWnVFu9L+vm7cXXdMzlD/
	38A2JuKiP4WOA4yetd0ZJU+bMDgJEVnN1VFFYkam7hoFxrTv05vWd2kQfpwfw3fG5VwqZTiwVaA
	YWdCcl8u4dBrfDi2Yg8TCSCHI98nh8UMN7AQT8WyEnG/dYD+CYkhW6rWcl4Kw3m93w7zWv+vyh7
	Abe+hH5GEkR2EeTvYU8jatSlzJ8tYOlY6BSV8cUU2WbgB1pvR9Bue7UUM6sbk5syFQOBOSrILUA
	==
X-Received: by 2002:a05:6808:8412:b0:4b5:7880:14ef with SMTP id
 5614622812f47-58542d0093fmr90407b6e.6.1797632542657; Fri, 18 Dec 2026
 14:22:22 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:22:11 -0300
X-Gm-Features: Aa3M54qHu8_hWQYZhjoFhcGRXoaehdyGeM_-Z_YcGL0o5tnQ1aac9KUEV8Mr61U
Message-ID: <CAGSyskUKQHbtG=L=drv0fkkrN7nAzJ2ttcqgPea=eCq2Q=JEmw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
>
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
>
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
>
>     sysfs: cannot create duplicate filename '/devices/virtual/console/net=
cons_target_0'
>
> and the target gets no directory there, so its loglevel can't be set.
>
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole=3D are created first, so cmdline<N> still has index N.
>
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
>
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
>
> The netconsole selftests still pass.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
> Fixes: 0d97bae9abbe ("netconsole: register one console per target")
> Signed-off-by: Chris Down <chris@chrisdown.name>

I would have kept the console name as netcons0 (without the
underscore), but I guess that is just a personal preference :)

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
