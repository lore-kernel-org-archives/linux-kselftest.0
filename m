Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423978;
	b=Dx64BDydCgcLcHPVcVYJ5heW9HmD5ImPO8lWC8FYgQXGFXkmqxWqoRYg8ACgI5KKYXuw
	 TImSKqSAK3w852R1i6z/AgQdomzmx1LFjYbdO3xUJ4N//ZpgkIkAx2TYXbEB3b/hlCFEa
	 EV/pBX+Yajw+ZomoIgTLep028M4w0R7+eRukrmH9RNLC7Bz7X1XWfh7N6xxzJX5Vb84c6
	 T6xQJQ7EnXZrJyXSyIagrgpBDmWoLJH49IS30uWgBwkSuEljxu37c6IrNZKq7KLrR4naq
	 6TviykcAdFidjngjGxKiuLVCfq+Jkmn4L51stgFwKLnsgLfzQ46vmDbnMPxidhhaZWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
	b=tnLxh75Ul4CDjSjGDmRypY6aO4B1hy0SYYx3g2xwurLdiQYz5mNSGMPj3DRmS0/nwjNy
	 Rp8Gn1BEgBukb+tn5G7xFDi/mWpP5+r/1dwK+wgCvy1fmsffdRiQCBf0PKb886LXoTMjO
	 q9Sto5IWKTEwbC8yCOtk/8jAmh33kejV72+0USS/AkN3jht6NnGH8GyN2sfYWMxYwrHOn
	 xu5CkyAfjRP3FUSOkpGgHwW0i5Kkg7YY/76cdrO8zreLGnaavvN27jfeNQ6ZrUkiF8y//
	 g/kPU58uLlcLFpu8PvJnlOFTnHneHRaru8h6O/kh3sRQLoK3zN13g77NRtNH7HRItKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1kTagy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38A8606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1kTagy6
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so1465507f8f.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:39:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423976; cv=none;
        d=google.com; s=arc-20260327;
        b=FgkSbJ/D2CesS5qnsm2jxA5CQFIg0So9HRu32DiqFk4rfVm4veQUcwFo7KLcB8SXv1
         Ybaj5ldw5YjFiE87c4oU9zweXFt523jMokz5rV1k0CUH8YNFZyiYfn6o894BAbGmyCi5
         NJdFZS9fGclSUmC/Zr+p6HC5OHn2K6OufzNP1CPIzapS72exTOe4lf46KzQ8pXnEZLwK
         LQyThOhK2PIK5BGEY0daE1bX9Aomhivr2YYi5z7vUy6EA/UNzuitnFb+Yx0cn/I5Jblf
         nDWp8C876BWdwo8hqPpTg/eVgWDbhyHJscphEZiAtKofQpTcMPkquKso0sOG9Z806EnV
         XyWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        fh=Lr4FIpJdKtN+3HwCmf0sAcVmTm2ho3a0EINHIgLb5vQ=;
        b=A37w9OxnBkaa8+2krtiL5PqL6Edq9+MdAkIu61QealNs6PbVVx6bQ/4AYS+xRv3As0
         AX0+apaxY2Jwq3P3wK+rXps3YEbttGTrVfmKnF32dz9+BtdO6tU7lhUxA/ubz9xGLiZn
         Rl2Xkwt5/I+cIx3BJPYpRXM8wvCh1nexnsoDU0QCi0PgthSsaqbvoXppN0xY8Oj4Vn+A
         cgZP1EpNEm1f+rMOyPDnUOknppnFeyI/EcyrZxrfNt1u2TOkX4S0lNgJHpOFUAZwpjTM
         ySdjRzTTKVYdv2Yf/V55fcKwpUEcBVjTioiPilEGvhhA938mmHfB/KNyCIy/EOpVugv3
         OieQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423976; x=1797028776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        b=Y1kTagy60UVFTOIUoL3JBVaTVIpZceVYJ9eq34uwrBmagWnIgCGDGmJ077fnik+sDa
         5BL9Js/OLq2Zy9KWp4DOX4GxgZTEgujmTRhVETQK0g8aKSRnfhxBVgQOjZNOpTOCVPdD
         b+1nN8cKJt1DNGxMU9WsYr5+S7/FODtXlXcHoZNfL6QJQVx4/BvBub3b4+LupIcU3XkA
         JwGYZmPSuFuK72DaSx86+mTf3a0r3SDuvusqJZp0VCDHLqY0OYTg+2WQZZ5L4ZPCm0FZ
         XFxcFrLJ5ss3Wvh27N86b5LpoTvRuZ+JF4ZdQ2iJ4ZIjM/MNE8IGUb35JvEN455qKQ2I
         NrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423976; x=1797028776;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9H/zH0qZw4vnjzttlOziXrgAQvcTq3/oA7+5MWnsm6g=;
        b=bSSsusqToUD1x9x5z1QDFcIP0NdmW8vaknGXA1zh6TwF8HSfCsSqjGRy5ALOedrjPa
         AyXTvzZYjCSCF2Rmgzf6MWzyiu/KwrMgSuumIQlaVhKGM9tBfh5774YU51gHuLs9vONl
         Qy07TsMH73Lz+M39ykCI4aBVqJYrAdAXUeOpXWRZzQyL+xAIQP6HjnwuQ1+anMhTWxEH
         km41W5zKGW3+ShFm/ZGdBC+DCXl35XOp4HDQDgD1zHQTtxJbH4Cf0usUqGQRjnBzO49C
         xwhNV8oJ7XSz/fMqZTCxXVjCWFwRfVQvfcNQ+smM7+U8IXWx6TsfJka9dPz7qEo0hY6u
         7vRg==
X-Forwarded-Encrypted: i=1; AL+hErGXqkljegfQQPXAquRAcvDCPSdXr6p7cOjvnWfAluhoIqgPmaLyIR5NME8XE4Sul4MZKr/LbykwfCJ6CKJipDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeAP18NdNqvFU0KUbnEDFvaKLvDXzB5xp7h5QHFMH9o999tpIv
	xXN7QHuJHsH09kcoEwwKTV9oeMTNUOKWscMskf4vMjNtVetUGRROgD7OaJ7YL6eXsCtraePh6Zb
	VBWpul5C3ilbrIBO0f9ISw0dXJeDrMbisQfxNPuqknQ==
X-Gm-Gg: AZFdTZfOC0hEvSsyKUrZCRrM15BcrInrjYItzW/psGT/nZBkhr3rh4NLMrJ1CEgFCbA
	TDMyCujCxml8eVNa4hmG3hu2ZbG20QvW0pOKH+9ocoBkyv1TFEZyFtF50qlqgfE3IimEiLdS1we
	MUvpJIimlSnVvH/qGHShBtbkA0qEheguHM7p14wgpyFsEfnInW61/Oc9QbCVLNZnfpzXz0KHMLH
	4htJTc99dNdlmQR+tNV0XB8Jk6Pr3BWQxTw1FoiOO7eN/dLiooUKjMKbCAAcpcVXNnpxrYhpW05
	AiXGFd5b51w/8ahjfGVC/Nnb3qJ41pjqHJWtMbOCevF378No854JVGXMI0E6Nf8zs5rvfiIYr7K
	EPqMcw2yL7N0C+C22DAD6fhb+0C5cG6uORTAG5qa3SwvbhbRz2gFjnoBo4IQMMpM70N19GKPHWZ
	6CCSZ8toRCGj5vCLZyh9DnAtvuOyPM7o58maCywjOVXWUuZSld/sv44X/NieFZpTFRoDodng==
X-Received: by 2002:a05:6000:1865:b0:4b7:66fb:b098 with SMTP id
 ffacd0b85a97d-4d1e909a641mr7242514f8f.20.1796423975972; Fri, 04 Dec 2026
 14:39:35 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com>
In-Reply-To: <20261204222623.50735-1-daspreetam4@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 15:39:24 -0700
X-Gm-Features: Aa3M54rOuzx3PCNLEyvbePOjRlzzROeTac-zbdG9mKOE5Jp6kEUavxkONCXjbDQ
Message-ID: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das <daspreetam4@gmai=
l.com> wrote:
>

Seems a bit terse? Why is this test case interesting? What's the
intended effect/output?
