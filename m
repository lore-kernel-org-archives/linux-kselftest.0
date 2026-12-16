Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464995;
	b=oZYI2JTArJ/8O7miu63RwlqnRDEoPkXd0gDrbN98f9cYUgXsHTQmGITXGE5rd67zDIpW
	 QiyOiqksi7cHzt+q3ZWRL2aRqadopha3vpf1hLBGOeRBMhTleMr50XSK+a9YRPfAb1Lph
	 eMq/3UARbjRmQffrU+TN5d3G6ebzW8rlnzVjmwsz+fQCf0PgzDQ2ABd5VENxwMgtnqsMP
	 f9rtOzdDIqhIenu2xXz79uOR6GataJVQIavTarcvywSftaek90h0peaMespchKxQXQXwi
	 VuBu6g+W231txCsfMxYvTttqPnbYObGUsFDaUM6122+/PkIUEcj7QdXp2etsUlfA3uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
	b=Dij5RgqxTcTtP+EYFu/J6X1bGGBzWRa4TTkbIRga0v1e9CkAIJ6iLjAj9BACqZjeHZee
	 kfaoL7FyTJ1lCcnmZiGqZ4EMm9pTfOiehyZGM/VcZ04tE7we/+G29IB/qmUlVnTRxKA3Y
	 377OoBNaFolm+vE5zxqODY4OfqXaV/Q5Vcm5hBqdrM95UkiGJjMccn0PHtf50ai22HLSf
	 oGKpy8u+cv4fFfX3km7Wm3ogAKdoVWF5ZjEFg56zhaw2QKFQF6xeWzfqSh4C6EpWWT45s
	 lx7UAa8FD46ugJIusNYwm6DbSulPe3INId7rccmeQe1q1739F5Da8qV8ALw0I2T1+Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84524606A331
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 23:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84524606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680b9ae988fso142119d50.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 15:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797464994; cv=none;
        d=google.com; s=arc-20260327;
        b=DSHSwFpU8C40HTZt3RdfCDIiF2CcKSACx7C9T0qVAderjkzTim8OfMV1TKoSWPvaNY
         x8yQuNfcPspEBUDeM2kCifOdXA6JmEriE/QnRrsSlT3E62rO5SZTPsIthoq0qGrbOsnd
         EG+ouwzgJAdytQyTw6HY5cFmBU5x3wgvyeZi9jawX/Ffl2ArkpDI5vcInaCzRWa97syV
         fnpTito0gbNzqtWtpHkhOQNNUndArJdpFxxndubYu8VY8pZfP6CbFf0qIBq+KSzrJR9P
         SpE0J45CSDqyqot2Bml5gPQ/h5r81gVJamKvVHVcICwgc0oF0wT/xyvjzOgKyzw+aXqF
         l+vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        fh=W31UHEhWHoHccsSB6OhsjieqTOAGy2cUrHRSlUZzRfg=;
        b=HK02mY7/mfBDzyjtacJaYdZJ9NuJ5b9qdgfyrmZzKElLCN1MYLaRQhctWm14jE+scu
         zAzPMLF3bOZUf3Y9vKRrqKz+2wyuOEw4ePXloj0vqtG7HPuclYlTPew8Y3dqmmnk8Z2o
         BUVt2Txf1/MyJxTpSNsLkjo+oF0CWwUKyCEqgw/dLR5hC3Mmfn1ZqlhdS9Oq2UufmIPW
         ii2hCu+HZYjawXPr6xcI9/ar0uGqyHiRgTdSS5GsRdq676xzZFStddXTgLH9kKz4okCO
         nU1o260ZXoyE1wsZfZ2gydsg3f0AsmtqodMiOTCHxC/Os1UmpMlJKbKSObECghpdA5vj
         3l9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797464994; x=1798069794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=WytLGWOyEUNqPkvFjzgQZ7oBjwVUAR9ziHiTULuwIXcmPlwQ20k8a7/paB3CxdM886
         m8eVTbKiAhSp7TagWPSqyca8R/+LWoznYzl7437KhmiZ/lAMkd+3W0WGL0DAS2x7CNIx
         yj152Augtb7h1jFhT0+DXl0AAUVdOpvkFX5CmOaAHc0bcMoLL9X5WzWu4U5G5Uv56uHV
         /WOpuCiea7GyPGPQ4K9bs5BLeAR3IUX5cOCq95MW41USBpGnw34n1bsqYbTLzOAz6OUW
         SYC1+75+jU7fXIEYl9ObCwfyNmmuaZCp889uIgf333XVwxcPcIFaski9GX8YU02hW0Ot
         X7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464994; x=1798069794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=QYHRSrOLp8oiTUvcVakggElzNLHUWSHKqVanER+KAOYVLp6NlPXIc++N6IAZHK0HGP
         xMcewaQhJWsiD5TGo/lLWdzTM53kXKFFlM//Blf3Lu4Xzu6bXbbp+ugz/wjNVZ4GRr7O
         tOnYnnadLKR0PAXIv31oC2hDTwDOXKX1TBDtRZBTohr+WYff/dCETbGkI/SfR9St2tIp
         NiuybJI1Xk7F//F3lnZSLdrKZdZZG3j2gWsrY0A496Z12kXbFTa4SYJR8BValoGQLzJM
         Pk20ers3vVvRsxUgpIUb+rlRtL/YbcogiTh2GAnbH8EYQaosL1JROs5hQRp/Vw3tDjbF
         CHFQ==
X-Forwarded-Encrypted: i=1; AL+hErH63l5LUg+6zgE97HbAPPWIZTOmvRn9Kx9pwVXgJwcamEK4Lh137G8QmolmZWBUSGFJ5/ujb/ey292ctvY+Kzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQiFhv5Re3xsSthS8PMVXqdC9fNidBhsh/4wwFWXn8sv/NandT
	raRzO9OXAKirzitcFrSb/OTMxjCbbvrF1lS+JE/66m1UXlNDYijNcOjjmM8s+XP+eEYF/IRT6e0
	5QeeRurXQYk4oUeRAVUdVnMU5flkNriPOPQIezQzCDQ==
X-Gm-Gg: AZFdTZdkbE06bFShHSlBcfDNK8Wa0ntv3qOV8InWeth25oWQGgysk+/fkSUl4ZPQqVZ
	1nVbifK/Obuf0tsCWljce4WffKut8jcvg+RAKw11N8EIvrtbdPXEuhzt3+qtqpXy42V6YaEKMFq
	cSooHYSmqNq7BmYplHIboBD25PiEdR9Bt+4mWkf5S40YcpXg5uUMfaw+DGq6lzQgD0lkdrFfwBs
	Z1+q/5EMdhWGqQTyTQ3VR7+M/MECg01R8fXHS2nz3VzKndVrx5rUyQ/uHXKj8tT0PX9HsDqNwjf
	6keqGZG9EPHbK2JUYiCFLQaAYp0v9aA0Q5Zg4E0fAhMNZxaJiWCuSYcSnfmiBYOFa0zeXDSGz1E
	5BEyr2hM1E0gXsgj2GmJKVkupJHZy2dnjprIw9lkeCaxBSyZST2dqzxzA1UMgI7y8SZiC0LfK6V
	X51stZWhvLhljPHw==
X-Received: by 2002:a05:690e:1686:b0:680:a710:b0f1 with SMTP id
 956f58d0204a3-680bd5ac871mr46915d50.55.1797464994516; Wed, 16 Dec 2026
 15:49:54 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
 <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
In-Reply-To: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 16 Dec 2026 16:49:42 -0700
X-Gm-Features: Aa3M54qrqItQrh_Dd25VF1jkLvFmr24HYyamc8FSaggAziVGJatU4JC1WI2RD4Q
Message-ID: <CAAv61uR3OxFGyEkLMV7dhc6YNU9HVktS=+Snm2Au-Qsd2E7-yw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:32=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
>
> On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai>=
 wrote:
> >
> > On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google=
.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > > compute_score() scores a listener bound to a device higher than an
> > > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() ret=
urn
> > > > the SO_REUSEPORT pick of the first socket that beats the current be=
st
> > >
> > > This has been raised multiple times, and I have local
> > > patches to address this and related issues more cleanly,
> > > so let me post that.
> > >
> >
> > Thanks Kuniyuki, I am fine with that. Could you please add me to your
> > patch threads so that I can locally test your patches in our local envi=
ronment?
>
> Sorry, I noticed that I forgot to CC you just after sending the series.
>
> Please check this.
> https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com=
/T/#t

Thanks! This patch fixes the issue for me and my testcases are passing
with this.
I will keep an eye on when this gets merged.

-Kalash
