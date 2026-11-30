Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060552;
	b=DYLtb1lG6iyPvVTYfCph0zdtOi+/iecwB4+FQrdpvgdm7I1/FLKMihHIjDXYnqI03tH6
	 WVDUX/a0dO/8Dmu7BM3aXuUHQCtxPL9FYvfSMsNBiUZCzM2zdjTv4zSJcwkW2m0aN1rfA
	 Nk/QXKo5iUnmmTHWNBfNuBoPf0MAbMBUEx8gmGwo/PsH0D1xOaGTbpfWAo2R5lYvhz5Nw
	 aDhLleAHsiv+6t5RVaKdc8b5w+bVvCkf/yW+Z7IwtlABck2CHHS2MKejyKSsozog4TGP1
	 JRmkM1otw2J84DnFI+ZujCzsXMfK1LRHAC5/B+0FbVtl6FPaSgChLml//MyVhmjuyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060552;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5yykWVM2Qg+YUVrJxQ/06E77dSTCuvmbCAq6S4RH8z8=;
	b=T/CVKdmHi4pckw6NEPmGVF9BFMzX4pVSIEBfJGsOJmLDpp1SBQFB0Atb8GItvBKsPtAU
	 g/n+xuS0PLxD+RJQ6j3jJuyrKoXNKTxt8Rc4L8Gh84POpbANUPnE5Xi3WQ27Sh0BNkIKx
	 TwwyKipHPU2KYZLHiaS5TBs5R4NSwcB7mdOV5sxUR7l487MPxA2ZBcZr1L74yfShTnxSm
	 DQJO4vMhf5w+xxW9ulZTYo6ANYvycMC+5GnMhtAkiS9i3U19AyN6MZ1N0u7TWEMKV1GZP
	 XHPphtrLNgg/K+AImY8ulWoi4zSStgZBKaeJRr6GPF5VXiqWV2i9rwHrTMHayFlBl/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E6C2fv5N;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ihVtm7RP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B7D606A332
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B7D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E6C2fv5N;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ihVtm7RP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796060551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5yykWVM2Qg+YUVrJxQ/06E77dSTCuvmbCAq6S4RH8z8=;
	b=E6C2fv5NfVgkojl8pEs0qvFC7jYdqgw/8Lj+TrWxjoxKRPfYbtSPWnUxFShgPYjUDdMVk4
	W48UxAWSFsTC8l9PSGAziajum13bVYanwcoCd4AipUAXyJ+j5sHSpCDCpLJVvA4+Klnuce
	viUhDbGD49aHJSlNzj2Y9xmej1SHGNE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-1lzKUuI7NqaLZohuvdKrKg-1; Mon, 30 Nov 2026 17:42:27 +0000
X-MC-Unique: 1lzKUuI7NqaLZohuvdKrKg-1
X-Mimecast-MFC-AGG-ID: 1lzKUuI7NqaLZohuvdKrKg_1796060546
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so5182618f8f.2
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796060546; x=1796665346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yykWVM2Qg+YUVrJxQ/06E77dSTCuvmbCAq6S4RH8z8=;
        b=ihVtm7RP7/SGEt3dQhSy7kRT5kwbqnmGtArz0tcV5mlsB2c66cB4jle+ZD6RoquJiB
         UwzC4HxqbEUWmuQe8Gsmrkf5ap2F1uxoXMi5yl6TkwPJuk2rJ1tNezHyijqs5yLj8USP
         zygWt/Ek0IcAjllscWNAh9H6yfHoHLdpHewi5OYV0pzJFm9Y/+9bTUsYTg/eWyVvop/4
         zpGli+8julPQyr9l5ltZb1TCh8mV2p5qwgQK9DiSh/SqwC7sZot5NxxcF35MX3msu1lc
         4ej2vcjHdS0QQzlZKhF/yXlwQX2HsDDpn+gaSq/imzzdiAdSg68EIHMxBbnz7H53RJ0b
         /jaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060546; x=1796665346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yykWVM2Qg+YUVrJxQ/06E77dSTCuvmbCAq6S4RH8z8=;
        b=h7MA3p7z0safcc5YtslVUlCU8MMpHHpsHuYpu/UAu/GArX80d6CmIN1qFSwZo0aPHp
         YYwNlXIMApXhiyvmTTf8yWQ1K36SIUuaFRmobzV7IkoWe8UZIaK84yuu9VaOyZ83S2wp
         yRofIH2IySMB3ZUwWoMAPB0TVbG0kFqhdiBagf9V4NO3PKTpte0wpuMnRQnZosYPEoU4
         gfK1BFVPKDNyZM4VVyrm1SmE2bBY5mBfSesAWcAbsn/hM6oYfQVDnNpFEknVqBdN6Sh6
         ncCwTPTTxrzzpBnfbvfHF/NJJFR5GNxCByI7XF+PdJVP5W2yiCigwax5+ujWaIBbL08+
         93TQ==
X-Gm-Message-State: APuU4Z8sQIAcQmFP8Arj6JQ/bLkpZVSrrKlfzS9USwKNhBdLbruWoBcG
	tmWwPCCV32/RwTL3pQHmVbvWnjDfYM96TyobBarBAfBEPl/7c087uQIsqZqf4pl+Wpr2F/iy7r+
	x87eFMAPBNOhXnt0x2e2kJeD0Is+jm89hJ9EkKQo6Jqros2qoRq4p0UTZZ2bUABpJChnbaw==
X-Gm-Gg: AZFdTZcQiQ6K/2XsxgGvBXYs5ezIctpD38QeLE6XPCxpvUy7J4prMJnTAx4Ec6wAMql
	TrVYXS5NokzjYKY6xr+UVM6iVkb1rKPgdtPdaMjDwjqrqq5YHrr96GaTo0cAc/oP4wsg10TOgbs
	BBrSHOb+faLPi0MHdAWYOYoctGQMjs+f8R2YUgi/1crY0QIJED7zoJ/RTLvl7y2PTWJ+cqugWs7
	J0FLvRVYlZFE8ilPN9hITgXVb5y2xZez+sqPaY0FudBqOPWp2sTB6ra5FWrk9llpx9lWYiCQ2vp
	Pn9F5FZk0cj0BMQNuyudiigsGUeaw/rYtlPAgBiyW/KlKvOIL2wUmnO7Y+j2UL3TCJxbKQPcWNd
	eQYTz8Dc3rH3fNP2QFdRmX0rL/+XfDoyS+0RNAgCHqNr527WK80FahfADkne30nxHHNoJUNHuwN
	eW1m8JczWATAmE4vsiwYZq8fTgoJQimRIQ0jHnOohFODNy
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bb88824fc8mr713152795e9.34.1796060545742;
        Mon, 30 Nov 2026 09:42:25 -0800 (PST)
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bb88824fc8mr713152225e9.34.1796060545264;
        Mon, 30 Nov 2026 09:42:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm935840935e9.2.2026.11.30.09.42.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:42:24 -0800 (PST)
Message-ID: <072fefa5-bc5c-4493-93ba-a17b765cf05e@redhat.com>
Date: Mon, 30 Nov 2026 18:42:23 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] selftests: net: py: close the wait pipe after
 reaping a command
To: Jingjing Xu <xujingjing@cmss.chinamobile.com>, netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org, kuba@kernel.org, edumazet@kernel.org,
 horms@kernel.org, shuah@kernel.org, sdf@fomichev.me, joe@dama.to
References: <20261122154827.1272059-1-xujingjing@cmss.chinamobile.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261122154827.1272059-1-xujingjing@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/22/26 16:48, Jingjing Xu wrote:
> Commands started with ksft_wait keep the parent write end in ksft_term_fd.
> After communicate() reaps the child, that descriptor is still open, so
> each completed command leaks a pipe in the Python process.
> 
> Close the parent end after successful communication and clear its saved
> value, before decoding output or reporting a failed child exit status.
> Leave paths where communication has not completed unchanged.
> 
> Run this from tools/testing/selftests/net to repeat the supported pipe
> handshake. It prints 16 on the original helper and 0 with the fix:
> 
>    python3 - <<'PYCODE'
>    import os
>    from lib.py import bkg
>    child = ["python3", "-c",
>             "import os; os.write(int(os.environ['KSFT_READY_FD']), b'1');"
>             "os.read(int(os.environ['KSFT_WAIT_FD']), 1)"]
>    before = len(os.listdir("/proc/self/fd"))
>    for _ in range(16):
>        with bkg(child, ksft_wait=3): pass
>    print(len(os.listdir("/proc/self/fd")) - before)
>    PYCODE
> 
> Found by AI-assisted inspection. Both this reproducer and a C helper
> using the existing ksft_ready()/ksft_wait() functions confirm the fix.
> Normal completion, initialization EOF and nonzero child exit each leak
> 16 descriptors before and none after; ordinary and ready-only controls
> remain clean. No kernel instrumentation or fault injection was used.
> No hardware suite was run. Timeout cleanup and a child exiting after
> readiness but before the parent's notification remain outside this fix.
> 
> Fixes: 71477137994f ("selftests: drv-net: add a way to wait for a local process")
> Signed-off-by: Jingjing Xu <xujingjing@cmss.chinamobile.com>

Note that this does not deserve the fixes tag: AFAICS selftest outcome
(fail/pass) does not change, and no system resources are permanently leaked.

This is a minor cleanup, dropping the fixes.

Also please consider most substantial targets for other works (i.e.
more reviews and testing are always appreciated).

/P
