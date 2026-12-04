Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410089;
	b=5UegLaDgLgHZaaLJaJAzlbmoPwJ3ZjC8BRSP8XAXnfjiAGePVUmMHm3nJeIhM6vcE9nS
	 WbWK46rzQf5apm9XdJhUPGKJS/hWdU6zdAA/PnIg7UF3UU1P2TkmSyDxYjlTEErD6tPOM
	 2a7b0RpiSQSqJez5K4icCJHsvjlTZllWQLDesReUfkvqq0jYOyeHj2xpXSbBTm7ZCHzxC
	 HIkbkTy4eKKF5rzv8ALixStr2AJqVHlj0QNQpNVIu9s/kdba3VLaXNvRlOvpNqQLHWu16
	 jQWeaR9GYQYQdGJ8YP6+cWJWYlV401tbYRcnZhW5vzK5Wv72NI+cQGXKpKYvwr0gAdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
	b=dY2qzlQswS600nOMhN8ESejNJVWz37XPQb6Ucl8rDDUOW8WgBGc3cGtCZUdqIvf3t3Ic
	 I3CyEJ6b3qqAfgiSZzCX4q8H+mB++V77EOuKk65AIifXl7wV+CqiPQlmtpGcNRR6rQyE3
	 pWxr8BmDrvR40aLd2Q4v2kwUuUZGbf7mrU/ua1ZAH/wp9agsDFit3RxsWCVMpdZzF9B3U
	 p8DIN2oJIffxhUmC+PGxZQ1ic+2e2E77U7s9wUmP7uGVuy2Zgf0nDdskou8B7WzXrGdle
	 /4ECSfr0jfC+ajWw7e4lddef998Rd1P5ArAS0ZCH9DoyBy92OzQBnKsB2ZZpdjckIGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3629606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3629606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdlcKSfP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so944a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410086; cv=none;
        d=google.com; s=arc-20260327;
        b=YyLFgT7fDJF64XJf7OkZskCzNesluakgHPElSsdae+x0sjYSqTQuTg7BU4Vr410P1A
         l+mqCAFnp3LiwJstFO8LogzJH1RlkF+eEbJ311Ldp5ixTtjNIpJBAsR2dWwzVnuTGzEg
         gVLiMqK36EOK73gn7KNuzVL2OhMKqKo/GedMxazPb62I9qoDXmVwUy70SBIi1jGnxj93
         M18Ji8pQgPDPcbf3na5yO3BdwCfPsCVnwcfGjwtf1SgqsWn1NjlYoPv/fyXmX85vH+C9
         Gb3VXi4MqM/xls4DkJV7cvVAbCx0T0yC8anOXoJ+9s0lt6lUQxSkeBPx9BXq30ZxJOJB
         L6BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        fh=uZDGJ9ffARExQvlTdU17+XyLH11NBiE1fYeO9NvqL6U=;
        b=YWlQvRKm6slZ/ELCEB3j6NlInot1YFKU4LaYF6P2lJv41JGcObnA8gvn3Lnd+8N7DO
         OZ2LoGJIRa6UH9BBmi9PUg94TlUtWCt3dP+rNTsrU7rfrFeGJwgvY5V5qr9UzB3IyHSL
         C+wQ7QMz05PTPslFJUeP79z8MZw222O4SIMfAhKL8uIVFKtvgU970ODIXJRcgK1BJN/+
         TqQlo3fASqgwH9faqbP12EWF0FLjzVEauA8lyJDWfvzRz5GKh+5Eyp3KiJ97Nz5W+oKH
         nJwWlYnNAp/Z4Vf1J75MHoQ92SXNL8C4Is/PfAa6ISeL0mvRFmTtxQ4SLtrYuAPrVLdv
         gYWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410086; x=1797014886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=YdlcKSfPovpaB8sQvFz83YtwMHRFFWha2eVwqd2IusigbdBhp6gL+GxYxY0Tl8g3x1
         jXqpr8xnjbC7MyUYaBbjVpMdGOPt6f+cBf9DEVl54xtO56smoj3+YyQQgr9mPuxrgwa0
         NEwNyj4vN+4NhNL9L3Nn8XtLbHHwToU621iFaEdurXm8RZydLsc8M/chXZAWI76HE1JP
         rg3O0M9TnhxyIASFBL0j32qlVM+n9FRlnn3so2Q9wYuEZ4kW50T/qcr6KUrmvPCOqtGT
         GrOP/RKIbP2aCLr99b/I+NoVKLKARQ/LdvjCO5wZxDkv4OcZmJWzzVT9fHTdaaZmEHaA
         6jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410086; x=1797014886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jW48cpJ0PEiByEHP56SsUnwXoThvkogab+4gYDZTLg=;
        b=Zx3XMxU3iBfBA2QVdr2c/R3zoRPGVuN1WfTcOxvt01CRwGCx7/JTTAA7HjvY8kL5vT
         2Yf3c/GxL1GeaKbgzLC8aykqwvZNece4FNTgSTJgvcFvLURehfXu+aPyVyxFbMfhB4yJ
         VQiEfm0wm5/7qs+Afbn1NDneQfknJTOEZsMRYk0oI84DvFuccFnphUbklK4RPS91TWSM
         YIEX8OLC8iN/m8iJMYAmtE+cLQbyI6mKnf+rrhuZ0gzBkJiYGIND89yQduREfZ1K4nkQ
         b4n0oSTUcZS74rsEqEgbrrCqqUg65RSbaKMTfzbyDJUGkGotZQlPFR0oyqD4XMCr0PWS
         Xyqw==
X-Forwarded-Encrypted: i=1; AL+hErGqE0oZMl09ytHbSdlyTSR1/ymz1WBEjZMoCMtWABnlU4schc6TLOlY+3sycXer6s0Ez6FcDm/FAU2E/QfgdLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9/bH0SizoTm7KmyXW66aON+ay0cejfFf7wb9u0a56F/w8I39S
	j70FsnciBsNMsbyfORrZtDKhXPr6ESb62vDHTLxKsCf2JtC0egbSO9MYDs/54Lwz9e//BLWqwO/
	flkOZLHzJNiPznohwVFAWIqFbnsl+7rrbfJ1wfl3Z
X-Gm-Gg: AZFdTZe+alttXM5fYVInFo/tAgzFupo5AeapiDpl/zdCoK22S9X0B08oYjZSf7/gS7Y
	sMsr15xy3R3UeHIOAeeJFJXNPczKF5H1yWLUPuioGOPd4Ss88aU4VgcmUUjn+6Dh1hHPxdAPLTW
	rT842tJRjqiMA7TLBPhpAG1VyYCP0F9OC/75fMeIWs8u6YVWU0ndtKa2WZ+NEJ7orF449X/73ed
	RznFX2/SakTH+QGrC7mp97OAz867+LB1QXFawaweiU2IElFovgQpe8RIAO5vjjZd1rSSxt6b5pw
	e9lyd3HJSuSG33GeRF/dq6ANq4JgnoogpOyfQWub3dxmzyaDCSF+pt5jVAi2VPIbk2L7COY0dCD
	hgKaCFQOZ2y45fIEB5X/vBBylpS7qjV2YXth8/SWbXjQ8WwhBMd3NnKNIifdETakpWdQC1hALeJ
	+n+ueQ0+7OM+TFPW2TBJ0Zg5o+deWLM2WwNlY/zoasPLYpcSg=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1628a12.6.1796410085804; Fri, 04 Dec 2026 10:48:05
 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
In-Reply-To: <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:47:54 -0800
X-Gm-Features: Aa3M54qI8sbKbET7D73B3U3y8-EMqzUXOCJGS3du6Rl4wykRaXHq1INKnljJXBo
Message-ID: <CAHS8izPFtjNv-Sq1XBL4p6838Tkj4Sw73B+UzmOgBX5AHU5-cA@mail.gmail.com>
Subject: Re: [PATCH net 07/10] net: kunit: test unreadable net_iov napi_gro_frags
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling on napi_frags_skb() header-pull failure and NAPI GRO fragment
> reuse in napi_reuse_skb(), verifying that pull failures free the skb
> without crashing or leaking references, and that unreadable and
> pp_recycle flags are cleared on reuse with balanced page_pool and
> binding reference counts.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Do the maintainers like or hate the LLM-ism that it adds tons of tests
for everything it does? Tests themselves are fine. Assuming we like
adding so many tests:

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
