Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796410750;
	b=bWCvUggZnw5/FNElF2msR9DF9bgkBE9eVl0Uo2ti6EfpKNrNRwWTvLuCXpdREchqcbY8
	 qU7Bcyq903e3Ik2duaityDokQnju6fZbro/Z+7tmy6+TAmY3wsiQiV47svByx3mDn5Aoi
	 j1uLHWQAUHRrNbbEpwoiP+0rw45l3BMe9GwSLO5ZWrhbof/A/21Kll83uyJvm0M4OOyHC
	 80fh0mCJGaLAl4b5vlQFejMp/LBcLk1HsSQuK2k166L2J3Es6VZ7bGN7pZ9fGDdO9iKQy
	 qXsTvxFHP9fzUkFNbnWwp0lNVB1aQKMWK/1Gh2piPjxVJaiNP8uH698rMqy2skG0yCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
	b=FCUbamly6l2o2Jugh7iKgGdtEeJgHztjIv4Z4BeHmb0jxkNjodyC0E3VdUh0PRam54Sn
	 OR7ZnZCDa8mexwvoTtTnmpQEty7ZxuC3KeIjWfBpwBP/Dsj11+wlGtPFhl3a/1M1wV6oz
	 ThTb+jlkvH6EsHNwstW7KTNjyGjiGAIKBVUOVG5UIKPXQ3ttxCeM897NCnjX9N4tnZZD7
	 UutsS1zET6Gi0mtH43L0gcM7Si2sVOunVOZ9CLSuYTCJT+eG9jt+u1T4TeGcfM+zhRth0
	 uitINFX29jx6tqKsAni1hjfHZ5K1V4VtjEHL4l+Ojaky5pifDNAT0LQK4q53RqlhzhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f;
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9795606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9795606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so1085a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410748; cv=none;
        d=google.com; s=arc-20260327;
        b=grGAfs9kiCom0nPoCOEDSbHpLbnKa8nEv2TRy27IqUtPvACKXqFj5KJ8uxGs8cocL/
         ogvxIvIAtmdZLkIeVczofO7gohGNafLjH+itTFEBP1nI5ti4OB3bJiXvF9hdnUgrbI50
         r4PpN4YnZZBSsG1gy9TJD0jCcLbnVJZ6KeWUXhBBEIsB3GyiVbZV8mavzlLcwvkBBqiH
         F31ryuZ3KiCLLst4SFSvWgn/ZcNBTNEZi0/rmQ4sWT4NgCUcj6hLShFQ2b5aCHQ1yv1E
         Wt8uuoTlHk63JnlfDY41nCMXcQucrfmp3FHU8//1NVGQ8ZET2FkahiFkgI7uooTLpIGF
         c/Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        fh=lxVcwhgg5uxBbStIM50yBweLjToMKXG4Vas7xYTi4jc=;
        b=aFBek+F7ROl9xQlmvyF0/dKvRJ9/uJhFqYUEVrkVEp5qghdgECMv/aoR/Yxt68yePX
         i4LyFLbX8z5AGY/HVY5Q9XGcnLzxnLp7KRLLp5h91/j329uHVoeCJQdIIXA2cIyi9OlR
         mtVKwammOvOFSsHc60yW84JYx8PzNDMEpjPQ/DuGRg2FIpJjuMvR5X6QUWN6WcQwyj6X
         NGlTXvwfS/C1KcdyukMv3YBYgtfVPhbrmpwU+lIyuYocf7onLuM0xv9Qd4Zvwx9HvhG7
         2JtZYiDotnjI9xXKV/mvCuTxyJv+GQ9LBNJN+j2juEcQQHl1ihBTzKY/p3IrYZRhs8yc
         qN3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410748; x=1797015548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=T6lolf9feoVZJvuh72DUTihItwIDOQ78Sla13t9XYHHVhvH//aQsc7Z95UFcexweZd
         RY0Ru6Dun26tXokJUl+yclqAkwdL5H2UfEsbCcDBUCkYyaG/Tk/sqeA6crChyrH9nFyv
         LREoDy1H49R7hZPBVLwe0VCnyTpzhF03K2vfpqqQe6cUZMDLZfTovOlyZU3n6dLKVRCr
         TPmtdgBTukmC/7skFVAzbgfsYhAM3TT3UtXV7CZT93CriSdreYfrTU2tqdaFn9y/Wsae
         ZfGmjrwaVk2KpigXHlVUeRGnF9pwgJKWFclEZ6S489aGHLCyOAx9T/5ynODSINIEKIgC
         q9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410748; x=1797015548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=rP4kliUqZq3uZ+GtjXIAQNMxb6ZzajB3KwL8rfDywv4q4lKMhGQQAk+uI9OQSGNaIF
         0tlfdnKP2viXkiMDSfpYcQTmRFqO8usB/1TltzAzjpqnNBptkPlgMGLjkzUAZH5moYor
         rKcSM2df6gR4JbwaAgVPTYsVrtMa/rIyGF77jRqyPapFbdkZ3U9WKbeCWGuES78K3kkP
         /qbKBgCr8KKeRD1d/Rpw4Fw+MmY0orGLNCCNLbXkbQCDy8TWqbXto5WRMspSx+0orvZI
         xO2mRuw9c6WfLEoaTaP9Zgrwnx1Oz9iai5AdvDpO0AzlpybO//M38OHAHuepWTZBevxX
         2vaQ==
X-Forwarded-Encrypted: i=1; AL+hErE6dFtU5CswC7rvOHSdxTnGCQYrvxbVoZm8uoiOshPF2sM/FwixEDFaCQwSJy8I8+LKMf7sYX0BwbacwrAwayY=@vger.kernel.org
X-Gm-Message-State: APuU4Z88pHykeq86lOI1RTj/fA+NLCxGJT4p4sjQHunkVA+Q8doSJfj7
	9p/HJ5GLRPpvlcD8dzV6Ow8DxDkWn9coYRfCTBlmcbDDJUcYincLuuGaa05o0j9/angSG8DyuSj
	Sa+cM/+aD261hHYPRJuXqniNhnqE4Rlp0oarBp7V4
X-Gm-Gg: AZFdTZfLkpuAKJ6CBP87fj4OncDig5z+vwu4QKTM40iyStjO4dd9ThbAsHjOZ+8Rbsj
	GPOhbYApKYHTdQKTGWrIQelyg9qJwraEsJvrTBQMnghK6maXR5xHDXmYipx5XOwFFhgAogZ94FG
	PLmsj7nv9DeLFPYD7TUp/DBkxGr9qVbfKpj/7WitXAnOL5yz6XdhY3ePC4SykdxsbzKMFNU1E4o
	U2E3BZbYbx5kJpiAS7NEukiuTLL9u70dUqXThtZu16SP3dhvlH9DC6wnvunoAa7MVCMXDsYcVTe
	EXHHqZZ7z4D2l/GqHeztqfXGlFLt/rkrkeG5SnY/ZHVZw2p6TTKLtGS8L0HDZfisXNX38sOHgBJ
	WD1zo8s76oUMQNPCqE7Z2vHVrmmmQDY6bO64QEIq/JHWuOuEBTk0vFeVYWIM847Y6+ZzZObXEjs
	2lRPRpvoIL0b8TGQzjpzL3jb4Ta5Sv15BhH72vsVxZQeix3+8=
X-Received: by 2002:a05:6402:c745:b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6bcd92d2f32mr2295a12.5.1796410747673; Fri, 04 Dec 2026 10:59:07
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
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
In-Reply-To: <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:58:56 -0800
X-Gm-Features: Aa3M54oP9cjH_LUsQQufMTVSXRaKNkOhXSTwJRPM2-n3yFVLsNEDc7KnalxdkcE
Message-ID: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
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
> Scatterlist and sockmap/strparser consumers assume skb fragments are

Is there a realistic path to get unreadable skbs in these code paths?


--=20
Thanks,
Mina
