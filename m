Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798043541;
	b=A5FTrtZxAA2FYeHA6LwcLPhpITyuvVczWkiYxoaU6Bu/fnmOvOW1DITrNUfdkrlS68pw
	 qneiUCuLNg+yxfN0eYJlgulVIFmTc6XbaM9YlzvCti0Goxj61e8QjzAP7649aFv7etyOu
	 V97r82lK725WODUY5vd1GZDr8Qn9abAMl/qDxo7GqzLn4C9KoYvRaKDuVGZQRbHqGYj9x
	 NiIFalUEhPNe3kW0NT9jaU+5/YgQWdewhbIDUDSOtD8u4U0LryLa4wCItMPETgLwQwl1y
	 AT6fX32PSumrIzwzIoXOcF5dWvueWX6nrMbrIHpzgvicSr0HpNEszsX94wIqf9uAcAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
	b=ozX5PuzvG3eeyufs70LS15vrmsKaFdS4A0ThS7z1UOqhz+IxrdBomy2SvquKo4AEocfC
	 X/J6gN+xfJcWxX20bVu8kfDDQfbv9fAEGdsWuUwxpdHucAqY5KR/MEQyS5kmHXRhFsMgE
	 JkVySFgPMIVPEBDIuJeA3dud/gc0ZojdogMfZmDmsSeYPQDkJKjZW4i/A/dKyk6pbyVYk
	 dH8RLTt+M4YacRJAAji3RyxPaFGOoVLFeZ8xmzbekeZFMW6cncTrWFl70zjc2tBn94vWJ
	 faIl9hp8yZYQi1P/KbSRs2+YokKuecz/0rg+SzTBPbrg9GzvIcX4KC/ExUKvBJNjR/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+fKNgc5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1DA606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 16:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+fKNgc5
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f37c79b2so20933947b3.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 08:32:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798043540; cv=none;
        d=google.com; s=arc-20260327;
        b=ce82fIttKFwncYHMn5XoxllaQZ2/91pdTr/YAd426w0tZXAna8pxMDE0MN9W8xqM0h
         9p2peb9wr6+3eLd5HovaZ4sqyBprThH6V8A/HVOq62XsAthXumLqn7GdlKgs7ffZ3k+m
         M2IV9rYF09op/xXhJ28P1/RQrQcm9hZjODGfBn4f8bfeiLH6b4uNTOaYXyyPONTB0EYJ
         +fKLCfhZpb4Ji5mL7COsE6ju3wry7kOF4jR+2jXpIGWm/+ue8RkU6M4ia991X+8lruMS
         1urdmFC+RPoW6+jOljENe3RWO3XoSaovsRbzayaVUhxD8oJVQ3esmP2gSRukTY6rCEiJ
         xlUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        fh=045iCGMWYzP0xG5MsPovxS/42xH8HpN65ItumVU+bXs=;
        b=PEoIVJvplEes8BTgf2bC7sZWsBRWdsdFoYQiyO616ZccJoFnNuwmfka29j6s73Ss/r
         ZJK95P7oRwjPweIX/bLEDZtdZxCvF7wty8T9P2NNlnNseflTZDTYym5cv55FH2W7TWg2
         gz0xR7XnEwBUsFjqUa9XQx5bFQPWzPkb2I8BPpO1ZtNhJPUQ1I2v20sexkN5S/x3o2gN
         uB6jFkORSbvmDfwwsqp+2bSujpTvqlg8xfHl6QqcnfdMF2nAcTF6VsvQw15tXCk5d2WI
         vj75f4BKPNQ8/9j1VXZM0hmhYzeZ8527xvO4OUl0h4XhfUJNMcWa58tdJGxOa5xv/XKS
         jX5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043540; x=1798648340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        b=v+fKNgc5lWtJFHAQmDBfwNS1VY0+ZNwiqLz8FN8fQkIk0C0eYfgdNZ1gBieauAjZF1
         T8nw8XSiYz9cGKO6f13/fEyshXeA4oINPiQ7/PoWQEDjPgP6B+hWMfWKGt0n0EK58gAV
         ejWkOSilyXBnsF8g5a9tFMHFZXklhXjpyzxIOBruCe8iSrhKZzOAp9k48HdzfHRoIBNf
         MAvFelTU9z/2tZkhZ6DaUXJmNXsT6nba8GPJ4wUOKP4FeM+qGZdUpNBxYlteP2fouAZU
         BDq6ScAopIrsfgVn/Jx8KwrQh+vlmh+7R5SvlY1/zvbmQTTNh9MBytYnGg73OA3YnJjs
         O9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043540; x=1798648340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/5VHr4izHRqiTBFRK58x4UTpFMd/jKBHR/kHos7Z68=;
        b=2ll9BeDI6mI1l9rvCTJzHp1exmdM/zIKvf1UrqeMn7NUOSh3LKucnaeuTYuYQLDkKy
         MAA2lunojdMUbNHN4DozXA4iqxC9m937DzkqFf2YHv4RMLgJbiYhRS2ze1/E9rLkpPje
         nJWmkR2r6UahYL5uhEh4na992ik5zxG+sDq/khcIv2gh/Wo3OKUSgi37CwyTFaepODRg
         oNXmcop0i7ry2S0GYaQxCzaQ2BaZaz5RU8Msc/HUQ/Kgs50UVWL30dTH9vmfj0bjRpf8
         HOsC3HG4g5c/qUTmoWDTdGFIDD6cXhRFvDv7MAp9+oPdwxLXjvGytQPb57Ur818whcQZ
         6s0A==
X-Forwarded-Encrypted: i=1; AL+hErHoJVyhHDZfuKww16zIKljo1Wpaor8+HbOxmygiOuRO2Ru8pfulkTMmKYLcwuuZ47e80xAT2ZpLl6Uy/ADp7F0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKbnWxNCFPDXUmN4SOuTq8wvqNrmTIeZNnZ18RPMomFyOy4qdq
	pdMICqks7lSVI4NMe7manWJt48XsqSCsFqbjxRo15G2sxde1zP4VsZHq3hBNk7zODK+6CljxfVY
	k+Ix6IQ57kKozHQq4u1JOUxjgVJ4L+LE=
X-Gm-Gg: AZFdTZfydbXgitN/zH8RU/7nKQebgLfdlt7YzYWt6qY0azA/qG9BjF4fMWxDEUonOA+
	gb3HWqTDiZhMiTALhGkwrb/mN31JavyueEvOKp7gUjCw9QtXfet49NNxP0yR4UTXh6g2kIsVIeE
	wBV0dIlWKJOq8VQ/c6LjWZOgtHNwtstSey9SvCttbmStkEBuG3oZDj7n9ZaiVsug1ZItPxeztma
	SORjppw9Ei3V4XiBFSGHZ62t8P/SbwotsYAfjPwixAggIkIgzyFdyVG5vTrx9NTh6m3FE3r1ve8
	zwMHbT2e3lrJISPVWvH6u54rQwKZ34b5C4h2nSTQzIKHIC4iD8LvwEfFE2cIegsAquAw0s3KXkE
	CbaFp2/m+vJhWFH5dsjXoRtE4l+26ARR3dhgpMNcM8p83HhgDGXlgA2/it5+xXtsHXhOwv7Abwo
	XHDsg=
X-Received: by 2002:a05:690c:450e:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b911a78552mr25678557b3.29.1798043539935; Wed, 23 Dec 2026
 08:32:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179790647555.33736.13837188157915614869@gmail.com>
 <179802600280.3646083.1912140611308737449.b4-review@b4> <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
 <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
In-Reply-To: <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Thu, 24 Dec 2026 00:32:04 +0800
X-Gm-Features: Aa3M54pwn7O7XFf2YcdvFb1H475dcjebexubWimYuEQ-ynxZ21UJu5FtIfCqUg0
Message-ID: <CAOhL8pYXekE4=h32FkqR8dzdQimTXu+GNh2JZM6AudGUaQiwQg@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
To: Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jori,

Sounds good, I'll drop this patch.

On Wed, Dec 23, 2026, Jori Koolstra wrote:
> Is there a reason you're interested in run_kselftest.sh specifically?

Nothing specific -- I'm new to kernel contributions and started looking
at KUnit and kselftest because they are easy to build and run locally in
a small VM/container without needing special hardware. I happened to
read through the runner scripts while getting familiar with the setup.

Thanks again for the feedback, and happy holidays!

Best,
Taiqi

On Thu, Dec 24, 2026 at 12:07=E2=80=AFAM Jori Koolstra <jkoolstra@xs4all.nl=
> wrote:
>
> Hi Taiqi,
>
> > Op 23-12-2026 16:17 CET schreef =E4=B8=81=E6=B3=B0=E6=A3=8B <yinshibai1=
14@gmail.com>:
> >
> > Fair point -- I spotted this by inspecting run_kselftest.sh alongside
> > runner.sh (which already checks for missing test files) rather than
> > hitting it in a real deployment.
> >
>
> Then I would suggest dropping it for now, until this happens for someone
> for real.
>
> > If maintainers feel this case is too unlikely to warrant the extra
> > logic in run_kselftest.sh, I'm happy to drop the patch.
> >
>
> Is there a reason you're interested in run_kselftest.sh specifically?
>
> Best,
> Jori.
