Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361028;
	b=kpB31RMelA5AyIWj3dxlNFumY+YOEzg00H2v9eGfZsEmKtDwmP8ZEeNvNIH+Tk/IWBE/
	 KA0gUHpDLVmq3wa9rVEPVxmpalCSbEetlhvK7UuLtc78rjOZAfe4j9ku9Ov88c7/DDDpN
	 681ep21tYAJDclY5yARsLpo/vcTtg9FMqgmUJbOxYRV2k27zjlJMF62f/Co96IxYP/aTD
	 H1yG7RZ75wsrPfBGMFEc8zcMagzswbNZslx32pfMaAtV3Gn0uihJuZbPtW+y09cAoyTTQ
	 JQWzbVg9B1z1QZEBSOI5so93vd1gHCKGivqw8kLv9FapgE0yJZ8h1A0YHWG1RGC8+Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
	b=uO3vFlAR5cYCGzdy2853/NmPoQtr63tedZMO05Dpbt2PcaTlY3WzZVRs3h4BWAOKxZFb
	 rLZA9sxoJ/f3dpGhnhhQh7AUPM/b5Abj6fyN/7JwcR96l/8zCdNP7gPdkmO+YcG1XmGWI
	 S9H9H6bvY8l9W8dgbgzkuZlJj+rJw57hGRxrvF18GK4/dMMWGjjJMt9KGpCSWwPjvuLE+
	 10wFye7GLQMLVWvorXgYRba8cgREvVGvZgDZX3/fF2tOHMsSZtrj+ccx/7+5hYbRw7cMf
	 Kg0vEdAxCD81xU4PIZ7pcnjiKiGaAhPfsjm7CGWIieVKQR2vjc6dqFZ0feyJk5j9oMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=TP27zSSK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CA7606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=TP27zSSK
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4ea3c5afaso9732417b3.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:57:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361028; cv=none;
        d=google.com; s=arc-20260327;
        b=hlLyfaRmlf8527VvbyCGWN+EnEodd/8pYncIADUBO6hLSK/wrXXiAuLLbIHGeFoyVN
         7G70zaSV0SdNVkzMldWDqhDSalEmxH5fnJq7wjhgk6blFpp+z2cHSdWSO/amYnG4xeZg
         xaboWv4sN5O44hIJOx0QzYjAcwvaJJEYX63LjTFEzuB/Jg3ZlPfiB8ftd3a51GJgHstn
         v3yyZm6N7IVOSHKaqfWBstFijFciMZhW3o0IFE8GYsLmzbqnxF2i94H4nBfqX3OhDpms
         6z3jm14mrtOrYoUbePK5/FLztc73TgK594aCazWtsBXr7gR2MJV3uSQqqRLD92CaBdTR
         H0TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        fh=wwDnGpReXZuO9jsz7OK6WoPkwHt9kawM0xYWpgCDSRw=;
        b=oYwDXSnWbLO+Pe07q7Bpis6HnGLgNFPbDpoHxL4apS2LBXCKyDlRvTis2F4NY2MuJ8
         xmZ8CzKDKGnle3UNXG5g5Ssly/GW7r1XlM0l6VElWRLG5NB4xFgmYtR8s+BZes0JVUs9
         dMWwPxZUN1/s3ag3QEyAWLgQMqifFOBAYp22+T2mTDOzHDMzQOLC0kIQm+jQqLVrbJ5P
         1cUVnY0Ura8SrZDdxITxdB/lw5QAn9cXDG5vYCnaN6Xi8rTlQmOE1u3Uh4E8SNOcS2BQ
         0f0sFNW/HFkUqem7UhMs+yFA65rLsvnWjwdSDgtfbiHtr+fGOKTwmHYyBoGGjKek7W76
         pUqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797361028; x=1797965828; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        b=TP27zSSKEu2A6hj0GaxEZe6EI4nvLyec4QSi7J9zbZDVBo9UFJalcUHUEu/y8Ovgy5
         NSFq2i6Px3C22qf05EDeiDF+J/iVb2adjWxbQDjmd78wZEy17Csy9FKtCLvBu5UiR11g
         AQ2m54TA2ju9PfBefDaPAfzEN94rcfk/21kb4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361028; x=1797965828;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=51kkGzTgXB6hA8RCGoNr+ppftqRaYRFByQwPa1WXqsw=;
        b=QeGo7UfmhnoouX02Cwq0IUHZKFl4yX5Z/oJFXGF0tjzIF+x1RNP4TfH7sAQyBY2roW
         8V9Qv9R5xN14sHmJXpMX8Q+etyEB2zIEZCDlqM2Mpn74BaiGGwk+rXO3l/ZWsMU2qn8I
         qFxr4OZ60EolaYsvTvOlNrtYeHyv07KVHia00d3Sr8kJuc0w+QPiF4o9hAW+vMREK5ys
         7AIwSDSOS39d58LYRk24V0avftwKYtrj0PJ2TjRj8MRfWBrzuVwCulGKrYstMwtgsjXN
         nZa41ix3tbqsJUyKCPnxRYW25pBAIxlY5ZttUY0issVFmzwux2DP63mtqED2c39JCerk
         N9iQ==
X-Forwarded-Encrypted: i=1; AL+hErHnkmM+3FhNZdYD2W144tGvSgqwU8AWheZy1V1kNM9IbwNrFIwXZZoyvR65Aw6hPs/VNmNgWRoqyTYzjRb8mKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGnC87yv8oylvfnq+nhi1w4qk8bQCysVI5xrpykl4xy71U44ae
	HjpEc1EnB8LxJlpKh5S/p7oVaGZw9MniJt5SsLRQmnOqu9iAdLLinCXRg+MFiMhiu71EI9t5DvO
	nOfeDw8LO3wJLrlrN/Xz+gKoTj6V0zKhEUYTfLKbriA==
X-Gm-Gg: AZFdTZcmKSvnOSjnk4Kz9wVW0ZVhI7iS+d6uSJRhnszR/jGHA8b+8dKUDuTuBwu4ssF
	InZz7ZW0q/h049hVmWosCovAyygI33iJ6FiNb9g4PB79DM16tDTLKrx0UQaCb/I8OrezO1pmqAc
	iW2RERZXIWKvOWyHJP+2fKJNOtDTzHRxQ0MmkYIWauuzv92IJblFE9bsK5SpY7UPAztOy/Npms8
	ldBn9/zgcnayYSNaQcY0A+7GwRmbIMFA3EVx0DEbwkeRuWp0hsX4KsCK7To6BiVW50dGfmBZs6G
	pYvOUAdVK6cgTnVyNzKpuEx6fDF8bBaoRmwVfB0cXjFsFLCo2rA0bcOcVQSZ5rBie7KY6pJ0Lnw
	EuR6SVC8Aijtox5sXgfpcD8f/MuBoFh8KTyhI66fafEQi+V973fLoqDrBTG7zCcBFUvt8+VUE6/
	Lj7oJUMbjSSnIH2C4FRNB3clFA8ofUqgPAz79eym7BCMlOHQgnsdO16LfsYVLOGZuki9SqTnp0t
	uNVzFAOQ6TbeOWMzoS6iqoyFqe9bFiTS2D5svoRcm2scXi67PnqNgV/4A==
X-Received: by 2002:a05:690c:6893:b0:8b5:6ff3:3414 with SMTP id
 00721157ae682-8b7bb106196mr217717b3.53.1797361027656; Tue, 15 Dec 2026
 10:57:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 10:57:07 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 10:56:58 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 10:56:30 -0800
In-Reply-To: <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com> <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 10:57:07 -0800
X-Gm-Features: Aa3M54omy-sckuuzloa5r-aZDKl8vvAHx9zDswBiyLnui2dECP26bjZlhioPERY
Message-ID: <CAFaZ9eqJ7-sCRo-xmJ2uw-At=V21RcmmnJFAp6sZxV6RKJfEig@mail.gmail.com>
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
To: matttbe@kernel.org
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 10:38:23 +0100, Matthieu Baerts wrote:
> It looks like there are still some issues:
>
>   # tls.c:1154:tls_peek_blocking_window:Expected get_rmem(_metadata, cfd) (2099350) < (__u32)rcvbuf (2097152)

Thanks Matt. The extra bytes were TCP ciphertext queued after the peek
returned, which the patch doesn't bound, so the test was checking the
wrong thing. v7 asserts the retained plaintext bound instead and passed
50/50 on an x86_64 debug VM:

https://lore.kernel.org/r/20261215-tls-peek-rmem-v7-1-3d3de3e690c7@certik.com

Best,
Dickson
