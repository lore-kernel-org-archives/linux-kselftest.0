Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656045;
	b=WIAkgk4nNhuiUKOqjYYR7+rvFTGyg1+dIwwQ25Y6PUiBlY1EbtDO0kJSS0Epk6UES5nQ
	 39j6vAQxz644Yv0YGSrOBWp34sREiql/Q/H5n5LDc7JhaUIJCBKZR1I+rxeYwF+LyGtn/
	 EwAFUpIPkxW3hnNx4XmmzModN7smd8QuNoaLLkM5JhbpVYZzQtYzX8FUdm9CNSHR/TNOI
	 /LG+wVbYYS03hH5P7bCfXDdGMUrdmGcNx85pFUay9aNbArm2t7ZcsM5PVKL7r98SkP3rl
	 K9YBlCjVKxYHQ9bt3sm5q5penaXsEjwfLvrGuxm4QBnZNCwiAtTzKmQjhE1sLNmWj9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
	b=V/0qfD0vjOWCUWyr5boWdUrwZh5+CYWFmFnhfZal59MPYoL77wJa8iPh7xQmz0Ph6LTv
	 t3LWR2uTfmpViO/pAQh8EznRpGkv68kU2ETb5gm5+8SOuXqruM8q7hbFHCje+wC5e6BDu
	 nVJ7iN0+/GW7cbwCmheDWaEPUB6H4Wieh3cicfZC2vicfrMjwqguZLfw7eqZXpcyiOuZX
	 9XUy6DBL2zY8m428uyAB+cpchguAkdHwnI/nDCqmtqoppNTnL+0bIunwZH+o7TW50B1GE
	 UhMj/1Q1VPb2vTacj3fNScGE9uwi9T6H+d1m2JUmT8mcLOjD+7pfST6WWUYFFnlyffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A14F606A32F
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A14F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso1386398137.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656044; x=1798260844; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=VL3jTF3POkN/6ggSZvtpc4k2UbIY3HUOObyQQMtnoLkhbP5Jfjl/8D13SlGtka5CDb
         s2Ivnc+dxlJGmp6iYOVOVMg9/i9g2z2R2IP0YOTRbURubhWsH35ZYPqZ068r/MGwo8ix
         n/JtmDY+YNd/35IYyzYgxMGoni2hXLdlgoh9M7IWCA3Nzy4BlZUVIdbjnk0VwGUGF8do
         x5AsQBTCo1Wh2bsyZYvjJnIVkydu76QgTNizP30r3UTZa0mNP3dtJfKotnTIhrlXhNiK
         rcJPM7CTi3gi/7U0JHnu7fFkB/8zVm53Pgs6aZoczt39r2Zbf9QPp7GBx489U+sppZh8
         t9sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656044; x=1798260844;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=f/lpozcBojSZxPzX5lZXpgA06GcJ3gVaPZxbeIvtJNlaZQh5/tDby+hcjniTehPN4n
         wIIPWgbDYNWOO99dVRCVkRcOMmUagBLpiC3IDzL6KfNgFDi3MLmsTc/dfggCZ2wwIdkn
         KOfytR93oQ0oytbWEw0PEROrtShWG+Qvl1VzaiQNkhBKhYTYAV+4tLZ0iiNAJOpH1V7c
         Z8wXQR0WpPbrD9BKOqqJ58K4aYmEIyfpH4zo5ZmHvQn7Bd9iafJg7jwCKE3YW0HNouuS
         Hz8EDO8CzOwYjikWbJ3egyJN4yt4mF77hoz7uoDqWivpAD+R2SyS8D3H9FDFho6Rvn4o
         HtcA==
X-Forwarded-Encrypted: i=1; AL+hErEFoJ91358iYROcVIFDel0IyA2XVJAsQArwXbLOjpVvlQBtY3A2MNp6BRY9e4h1WCVAIAVh0UU55/tvOwczka8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJHvQIzmYo8ywWi0bnltQfXfnTPRGHMD1HtZP+qkvspMufUhTy
	QJQqQ9J07rcbr8lQADm6jKQ9w4oB9EhwWvFa5jHe9huHxRjXljJ3HmVu
X-Gm-Gg: AZFdTZdi0nENw2O9XEBRaCV/98kaeNYI+qsW2sfaFcVI9GSdtr4xDUVaqFIJqiDkvUL
	/rehtsn0kpyBY+kymiP+IG7+ZG41ZWvatw5ficywwYllexpcQALbVw3JaLk/GJcvD6CVwOjRJ2S
	5fs05CF4jO1JxYqIEg9N6Xf7gnnXmkTkB/6CZJU78IUfwoCboBK46J2cDpWUdh0+Y7bP6AQ4w79
	gaS72BBWiWh3yny5biJxFuaoiI0iiM4Q3wP6Ojk+tMNKS00iTtiuZC059itONSdg020N4HVK6b6
	N4Zo0m4TDrhJFq5WKUHEbKThwt3PV9YkA/lMgS0iT/MjsC0Kq1iiOBRVnpNUougSZ+lX2NllWnG
	ZV/PsWJm4zBhEFm18Vi6euuVLucnzwFuJzqLXsB/r+72MYXG45aTBC2aaWJbjWmzPAq2AXYtQ6N
	LjzLyMEOe1YT/ZvtLSc2MBFDLs1C2RVpXtMYuWm3zxYcOdC8fRW5ykOxxq8bM3r1C6u9j7Vh56J
	33/f+l3/mGCFzHDChMayJEz50RoiNXRRn7DW3vli11BPmb3F51fduXJ26HP9sbO+rEwloBBwT7Q
	lWPkA06HeJ5jZ24TFT2AYw9dgu+8L5SSPUB2iMxO4m+LouPazEKcWfiwlWjV2jte4em/bJqz7FD
	HFq2k4+9ZJcIVgjlrrSklNySBcjUpDVvxXedxVofyc6442u9aYsvKuHY=
X-Received: by 2002:a05:6102:f85:b0:7db:1b97:24b7 with SMTP id ada2fe7eead31-7dd930b70f0mr106499137.36.1797656044087;
        Fri, 18 Dec 2026 20:54:04 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm198870241.11.2026.12.18.20.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:54:03 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:54:01 -0800
Message-Id: <DNOFVSSXPOK0.2YL4JD600P5OT@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu" <wusamuel@google.com>,
 "Shuah Khan" <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <tweek@google.com>
Subject: Re: [PATCH bpf-next v3 0/3] libbpf: Load objects with weak typed
 ksyms on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>

On Wed Dec 9, 2026 at 4:24 AM PST, Geyslan Greg=C3=B3rio via B4 Relay wrote=
:
> A program can declare a kfunc __weak, test it with bpf_ksym_exists() and
> call it only where it exists. On a kernel built without
> CONFIG_DEBUG_INFO_BTF this fails: any typed ksym makes libbpf load
> vmlinux BTF, and the object load fails with -ESRCH even when every
> typed ksym is weak. We hit this with bpf_preempt_disable() and
> bpf_preempt_enable(), declared weak in a tracing program that also runs
> on Ubuntu 20.04 kernels older than 5.4.0-92, which have no BTF.

Sorry. I have to take back what I said earlier.
No fixes to libbpf for old kernels like this.
You have to upgrade.

pw-bot: cr
