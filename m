Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332297;
	b=EA6wxjyTpjYy4ESjDz7x1D7wbaIzcu5YnJ1NzVSaV177dOrbx/ns94UYhpJSr9XiAp7N
	 51pYcNfxmIcQGyDzTQivTGy+XC3zf4xofi3uJdMLHwSShFUM6P9H1FtI9kDy7K4b+OV2N
	 RcjUeTrimklt2EybMbH6keHwE6fCURUQpM8nXWxLVz2dKS6Vnw/+o2NsXFvDhWK6fCjrl
	 1gcHKkEOc04vE4SHvAMqLhiqxE1p9oCdCh6vkg3+9eYS60Ppot0YgVtElr19tekGd0vvK
	 6+Phy74LC5SWR2dFN4fUxPZqn8bhp4HbS5dHAuPeDIgAmEcaXqg/YRXnPnZKLxuOUCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332297;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
	b=0CkSMAo7lBtKOnl9A4PLvgRzGcTKOpAeAmUTtsIPkmhg2ZvLJfIUJA/ffZDXLt9QCzeH
	 5EsZ4cTsVTQddk7UZzhM8zPZxWKF696xjflN3axNQZMk4+KGkWiyGU6KTWL3RcNRxU8yL
	 7D6ccblgK25i3QxPb70mGP/b/9SDVTRi4sbspxmPeeJCTGcbg/bXEi9T2BXy7hZkw9Xhs
	 ggh0ymFwwR8u+2+ssLwTjgWDHkNLeBU2CubirgivRF0qXnP3lLzSNk3Gsr46lBfMKXtrD
	 8kzdkpTcpVbBqMgMBuX1DYCczNq/ZzfW3cunvnILpwKPVbcEwXPf219G6jyXgqMyKkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W+0N8YR0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aeNZykk2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5C4606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W+0N8YR0;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aeNZykk2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
	b=W+0N8YR08bfQnkmV6yM32HKqGzim07Xa3L5Ooh88b1CuYw7lwM/ZApvn8iRPvnabU6rAg1
	mxp1i8EOjpsj8fQb8VgYR49YXQX6NcHXZfx+Dlnut/kZvp6foQTTAdyIHlvHDw8fh58qyi
	DUDVpR01TmpAGi5Znzd6tZWzz/b1SYE=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-oej9DsIPMa6UVHqsv3lMKA-1; Tue, 15 Dec 2026 10:58:13 +0000
X-MC-Unique: oej9DsIPMa6UVHqsv3lMKA-1
X-Mimecast-MFC-AGG-ID: oej9DsIPMa6UVHqsv3lMKA_1797332293
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923e17a6723so1173406d6.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332293; cv=none;
        d=google.com; s=arc-20260327;
        b=e3jw+uWCJlMs/n8wwRVxbEYF+ODhvazdw46zWbOdplcJNPQL9bKTBmpxWG30zAlJP9
         cwrRVK0GZ+9bql0aetBx6JcqJFT89K8QPON8979yadaE0EofTFVyb6vZQIS9ozKoz+u7
         7c1ARQK4n+jkYG4jE2K9f05/n2e+QUXB2yVts7CeCeIE+FqqRBxfnNKN/IBVNEoa8oDL
         bPzjTxUkUM3HoSjO8+ziHcrRefnlvilvbwFeOlEUCP0rM6Bmi8Pgvjy3+pTh1MYKqlxQ
         IBe3AA7ye9qUvsOHOInR9cCL2AA2rNNsMegQ4qqvEPzTErgu5yYoVppYrvVwCL6AbV8h
         j2pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        fh=b8q7R4P2p5HoNZXDPpaiNhdCnfD6NfKao3r6a+KUlPE=;
        b=dgOCbSJoeBoEdwQjcwIyAXSJDWPUfkTy4E2jIczmtr3Fegb31+pxOdxIgvsdIRaFEY
         s9by48xE3C4CVltzEnGj9SqnsPOpj/4jVBdydFClmc3ykhzPi6hXxrNYGR5qe0yPwp9P
         id5hrVZk414qDzLxBKdJX/Ozk4ZY7q2huPS6uCsElKIU6asHxKZalkoNbKlD7ZIi25sc
         f5g9rvLlo02tlUWSkydhpGSU6gmx/OCywmcMeGEPfPSdfnqAr41geChglZsp9km9acXs
         xBGjMVUC/vyCNQmjHW2WcF5ivumUdVtmdQhmFlk1ZydF0n61XOLYk9ekayiPB5Pa3ZGg
         oiXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797332293; x=1797937093; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        b=aeNZykk21bew+GHovCy7E7dbEoW9JtTP9rDN+IfdRr1WjP8hfJIA6YkQYD0zRU7Exi
         L6Xt7lnTfRc8DBm9NulhsvWfJY4xZ/+m/VN7k4xztps9s4tDKa0rFE4B+NohhQSJvfpG
         HNm45aeRtAYAiXepKV+AuR+F6bG6g/jU7vJrVc1t9qjoO12yIUwKC2UOByF3yaMT7r2Y
         G6gNjDqElnu6N1eaP5jg1zbfzx1FW68MrugAwRMJCzS5s46pw3QAiNouFbT6f4er+uox
         7zxxPzD3aDIz2cKxssFZUrNO0hFCsstbdsEwWUxhJQMYoxQfokjWHizhWrAxu5mYEbRd
         rjhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332293; x=1797937093;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMMiSmMVlXEJF6+mtHIYeLs1qKLOPQMjlXCv1jXDV5o=;
        b=k9lja/vPitCu/zXkQpWdep/pdGt+s5ddB77UYmlumCrAkrjNReC5RfVVFzJAjoOmHV
         wYqYL/vLV09WbtRePv5g3hNjctstDwtQA82vn1b5TddpywMiThOyX128+frKd4y5smbU
         +EmnUR2PFJHiPgro3VNt3yUpH3LJCQ4wn1wCznuGCOl5f9zpMtIWHNWhQx4ElfLHnbCn
         sEWiY6QszzLlU5qHY6HVNnoJGVXU9/wZcP91CHslsTz81JYHaOTlit/M+bzZCvigUq1O
         nRoicWXdtyCTakMUyN1dv7ehf5i5SOP+UTfPeN3veZKoK6M1khwoSro4hRrcg217U4tX
         4bCw==
X-Forwarded-Encrypted: i=1; AL+hErFCoMa2MYS/38C+xPZNDKUsl3zA4Nj5dx/PiSE+nfd0GwAf9k8QM2NEGezY3Jnri22VIpmlrJIqX5hGKedXMOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRgY1eNg5OU1HO1drFDz6qgf1PK6jdTT0bh+WIXf5eymeO3kKd
	CA/zSCtDWhVw54bTcFIeGsh7S1Hz81f5vR7Dy1ULlgZwlodn2WxTDfV1o8Y7N6n9Y9RNksMzXvI
	tbkUIBfTfjZ7iU6cLo3JUy8nAiVT9xFE0v2hVfVaKqxUx2GeodPEqEPx16DgIRcl5QczadTQ8xl
	WhAZVJHaMoYko5F4UgZcRl45AYPJhrQ17+KrUtLkj/5NTL
X-Gm-Gg: AZFdTZctam+EcfK0mRPontK9Mv6qjPmGh7H6tNK3Q4kD6ycBDS8gP7SDA1RTpW7m8oe
	jOEUTaH2UvqdTjKMa3bAD3n/BAJfmS75w/WOK7n3CZVnby142Ej+GX1Q1Zv3jV3Glqdfihfotxo
	SiP2nidJKWHDklCDvENzfsfvoq7nP0pHHJV7xlTlO6gpOSHcDn7UA9itYZzNbOpLP+rLM=
X-Received: by 2002:a05:6214:3c98:b0:924:241e:d1ee with SMTP id 6a1803df08f44-924241ed29emr37534456d6.4.1797332293225;
        Tue, 15 Dec 2026 02:58:13 -0800 (PST)
X-Received: by 2002:a05:6214:3c98:b0:924:241e:d1ee with SMTP id
 6a1803df08f44-924241ed29emr37534066d6.4.1797332292635; Tue, 15 Dec 2026
 02:58:12 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211170758.91995-1-sstamou@redhat.com> <20261214140518.72466-1-sstamou@redhat.com>
 <ayCMrZAohDvgUHSP@fedora>
In-Reply-To: <ayCMrZAohDvgUHSP@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Tue, 15 Dec 2026 11:58:01 +0100
X-Gm-Features: Aa3M54qQNYXSeRZ_fqcwRDFNMRo7aKECbm75PSE7c1rFozObLCfVPZQBDXS-ERs
Message-ID: <CANf_8NGXrrzh4ck3EKvyvwzh_RzaKw_3bbyX6fFC5EpdKib9+g@mail.gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	kuba@kernel.org, linux-kselftest@vger.kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, shuah@kernel.org, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin,

Thank you for your review.

> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
> > index 0ee859b622a4..f22c608c950b 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -1,8 +1,14 @@
> >  #!/bin/bash
> >  # SPDX-License-Identifier: GPL-2.0
> >
> > +cleanup() {
> > +   ip netns delete "${NS}"
> > +}
> > +
> >  NS="ns-peer-$(mktemp -u XXXXXX)"
> >
> > +trap cleanup EXIT
> > +
> >  ip netns add "${NS}"
>
> Nit: maybe trap after adding netns success?

This makes sense to me too. I will send a v3 with the trap after netns
add since it's a minor change.

>
> >  ip -netns "${NS}" link set lo up
> >  ip -netns "${NS}" route add default via 127.0.0.2 dev lo
> > --
> > 2.56.1
> >
>
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
>
