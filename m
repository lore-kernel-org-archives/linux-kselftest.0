Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406356;
	b=vG99/oMOB/22XYKPswXf3pnGKQdqzykzq8t+uiEsxci5E7K+3wyePUDLIWvnn8jBZ5j4
	 V/j0Lnhsgu8LGf4VboQ1sREMRTN/5+qgZxMlBSzsffIBgU1zu7xOG62w3Y4r5olhUPTyR
	 +NL2wmX5WmqYQ/T0j8T9mVoymGmOv+nP6hqEA0ZokFvMT0BqiWxYKwndACLkja/0MzX30
	 bSht7qoZRIV7Ecay3RhY1rN5fFLUIf5CCX+HCCDYl98VWZxN1rj+glZGMAxh5GwwayWG3
	 8DtYjDaoVQjeNE5j/WyyvTwwjIflTY+FNXF8iWRlovatwLIzoBVqupgGZaw9IaNCVFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
	b=Cz0z8WGJxO8Kalf9bYHQbSmIwE1JU7jFIl56D5qTO1eQulxplHR3r989aJpO4MeKTtMn
	 KoCnavVuFsUwUy2pkXQpl+DRODp06ghx60iVFVIpebuj/l0jgVPluiS2I+gJIERNmyFgp
	 B35P2vDsdF7JeX5iyxbLliCZwej2s/1L66iGBpQy1/vjnZLPP19+lfpTbdrHjudQROIsI
	 mfRJcGtsgK26YefQ1kzfoJU+01D1WwNoEsEUUU/v2k493EJ47xein6mMcqTSRrrXxKPHB
	 yfMUbMan1LOjwi+x9KuuoZhrY5OV/VTj6+8vNwbL5EFEJQ4N5aH4uLuFxwM5wfbKDuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hoqD/NZz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484CC606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 07:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hoqD/NZz
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1562496c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406355; cv=none;
        d=google.com; s=arc-20260327;
        b=rCKtnRVD/HWl9Nd8lZEesQNSr0+BWwMeph40DzPENNKdi9oBnXmY6fo8V5/ubXEmJE
         K0pcceynm8csm4u2zryGFGEFBc286vOORa4pAJqYHDOUNPiAZdwTrTlVcadPqIuKJG8s
         FWvQf3YDJVBvnn+FcYorn5D3SFT/sTFEURKM3aYU/Ya3JGdJr5ckJPuJjANmMlxwiJba
         AjKPb5rfYa8Fi/mVdGvsmQZUkmx46z9kSupyhicezFIl6b0fJdEV4rUKxnNnPt+UlLTM
         XYK3yBddNvX1ELV2rLn8afj8K8LhwXxt2aH+VW48yX89jpq7aPN8RFYTxQ7vC0xEUVAb
         r0CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        fh=K/Jha7j0UcTDh0dLbymGhwOwCa0XohfP6Foly5ZKvvg=;
        b=mdBjIIITwI7YzEmcSaGvZDGpTMJtm6HobdLxGMwb7pJOJqfEIzdYFG62irV6stIn8Q
         jL6INTRUKuQ4itivEWlVCrJUoapA311DYOGa6Vd9VYyfHjhFwECjAL5/9ZDhbckmHe/0
         v2vUpmzUNtVuiucnE08ew25qGVjCAl4l6sjYDrEHX8pWcyFfUfxI47fiwb6sF55VMC+/
         +DBABeMPjOZNLdcUZHB4t7t7qPmftfB0mKKBzMm3Vguru1dcOOKHGhmxoQNNvfeWmVGR
         ckSmwwOuUyRWAvFpsVrHD0xvvH6ezX/G8y33Lja7YexZ4Bbms3zT0WjRItMcolRsXnL0
         mt9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406355; x=1798011155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=hoqD/NZz2yFTXJ8Yfwq4GgT0s7YFPc/USZ2885mCAwhF/z3I0/SbL4YeqC7rqBO+76
         Q4ENz7Nh9GQRCGnP8twGhMdVJskAq+lN0lLUCJFxeUWVnp3HEgFbchlTJ3Alv59Dcgrh
         uVQkvPn1L5xcvC91iJwDaI1HHqb/d0urocUTvtO//GNNhd6z6Pm/NLmysKB2Bfi81tvw
         DJBljgSMITx9QPd84EUhTOFZCTFH5dqjnQyBVpx8cpcZGnNYi32KWwKAjbfW2HllE/xt
         jSHpz81Dcb8I3NTi79QkA6rJiyXQpZRAyKecpHC9qm/l05aYEZWJItJc3Wd2aJ5niDXO
         tyRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406355; x=1798011155;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=RboDatDrLBvkMw4bR1RY5FgIkbPtuhn4ItX4r6unOdQv4DFw0uehI+1MhqcvVvJ+tZ
         IvszW8IX79gKAVG99UEUMtdGtxuxl/YvcLiWs9QD4VJuXeXgxYr2h4JJG9jcEfd0xhvq
         Hgjw7P6WGwlYyNh0+8rj09XDTqoqBOJMDiffzapPboJzP0CT2uOwalHlfLhQZbcZ3a3K
         2Dy/2w4Xc/H6JW0/9h4pSUa30OuelTSHy4TjlhKFEulQKDWtXHxjB6/RGabCwqtGCL1L
         +yNkwA+bjJ02pvAXzeyKNLdRM+1qCQCtbCC/bVnDhqXmI+3U02CjAHKrQPP9UkH+uAsu
         iYFA==
X-Forwarded-Encrypted: i=1; AL+hErEbvv8ppI5lck573VsWmakKncid9OIiqCmq3c5+c2aisWwSeCCxCvPx8eYTfjnjQ1lyaxIBQyC1oZwDdinpMVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP80iSN73oqnEX0E44MTwybs1ugauZXuNIx6Su0MuoaYumTerh
	3J1b1D2Z8bi4shNqWUvDN/m2S3Ho5u5N5sE5JJXHDuGjodHphzus/wmA/c1yBF+2zeKAaxUJhX6
	Aw/HssOFjOHgSEhJa+0lLoHuW9k8QxkZd25DJxWIo
X-Gm-Gg: AZFdTZfER+jYwSHxfD0ZoVdlMgFweCwjIvqw3pak2cCPGpCqENQuDeskE6/V1/C4kzp
	QO67eJPDJvtIhJ1MLz+u4ISWhYiIQ7pe+Hl8vn3CfupbqGkNkfQVjJ/UoIw8R3NyqT3yz0V+c5K
	n4/kl4OlnYJdw9XrHoJ4pTiJWXf2exEmmVci/TwcFHlpJ+nd3X+trOedLAeWUhZfYhjCGga2Bis
	mpOhjty6M9ZvksJxP64p5saQ0tyvmpA0xdOpJ5Jd+HiuifWW62LtA3EkSmrf+YrTKEILU9X4ke4
	iaTClItPjLkA26YPfK0q+YzZ7pHOHH0B4bFKbmwCpEwnWU0U6aSZCnBZw6dCEvm/JZ+C1AKs8fe
	xLHBOoD1Kc2ZoI47io7Z7UGLsZKo1LGUG5UJh7D1uBimyPnQ4hmbECZVgXEzQleTQS7BbruM+tf
	5s8MMQGNE+ZlZ3yxIiReaeA6KRd6jR6C7rDxLgWfm8D592v93myMEH6JBHoKzWrBWAqRaeONfLO
	wT+yJB/rf17ngpmQV8G5SLN+zWD
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1fd3:dece with SMTP id
 a92af1059eb24-1b857c0654dmr1970430c88.7.1797406354418; Tue, 15 Dec 2026
 23:32:34 -0800 (PST)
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
In-Reply-To: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 23:32:23 -0800
X-Gm-Features: Aa3M54r7Fi_tUZio9TQO_MTdbJbKKE9ym2pLpqmEJ6Mq7VNc-ZfSYP433kR5eG8
Message-ID: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kalash Nainwal <kalash@nexthop.ai>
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

On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai> w=
rote:
>
> On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> >
> > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > compute_score() scores a listener bound to a device higher than an
> > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() retur=
n
> > > the SO_REUSEPORT pick of the first socket that beats the current best
> >
> > This has been raised multiple times, and I have local
> > patches to address this and related issues more cleanly,
> > so let me post that.
> >
>
> Thanks Kuniyuki, I am fine with that. Could you please add me to your
> patch threads so that I can locally test your patches in our local enviro=
nment?

Sorry, I noticed that I forgot to CC you just after sending the series.

Please check this.
https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com/T=
/#t
