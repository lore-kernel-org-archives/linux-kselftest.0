Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455244;
	b=nBf25ym9se59cdsA1Hutln3264YxE7FTEIcgYBX4A2XfOOs+NwCcB0tV9/+APYv/f0Mv
	 z7c2IElHfYSjZCygv4YYMYFIozdByClrGFuvk0U+dPABvFXE6jBKpi306376Bo2haXy+a
	 2YVkvfkqNLe6VBlWMWR8JWSVKoCtT46oAu20tOua1zXNklp8JQT5hwdYEgL1i3qAjpPo2
	 PaApwhN/jTgGl/M4eNP6l8vRywzRW637lzn3zt0jhOl0DHsnjYIeG7Jlpoi7+ataDbmeq
	 /Fk4magnzH/tma/njI/7c3WmOhWrjtsfi1SgiX0tyKGR3b+4Mqk2qPfA+zFvCc4MtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455244;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F+6ZJSayUucWc0CiPkNfV5g+EOFAsLfdarsm9eO2b8E=;
	b=qkcDixU/dUhNUfd+vrybhfrsJKO0/0C+vjGGoFqZlnj1rk0ZQ+gukMwHS7GjL8HZ7A88
	 Wbj3upms/jSGhiGwzSL2uQAsK69MCjVDhuoAfzFwJW0Mn+GNcNIvivp/dOp9FrMrDw8Zl
	 JNricEZxdxfkRJc+xE4b3hyKRcmjlmrl3m5r0/OH7cA6gZjaxoWNKffXZm8noxAQgp4v8
	 AIAzuTpRVQ9gyzyI19wBNwOiuhMn3hwyDMzdSs8kWpEHveZ9vBgXj5nBB+Sl+HRnohmAj
	 PuDKWXnDiDYbd4DQmD/nORQRMgj4tkuKEDVFQ79+IsovHA97y9l54Jr8tShMsxl61IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvnYZlpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2DF606A33A
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvnYZlpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07EBC1F01568
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455244;
	bh=F+6ZJSayUucWc0CiPkNfV5g+EOFAsLfdarsm9eO2b8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GvnYZlpxKL0N/blDQMfw8Qs/UwUO/GDk5Hqtqm6kmcl0EXB/gfwio0kPN8/q3f2Pl
	 UCLdoAGfp7xb/E3JnbiSnWExlbNh9FVPTZxDkLNvp52XgbntSIZOGK4nRZgAvybihn
	 mRqEOctFAeS+PLhozCLbXYVq5DXbkSHpj1cupjOkqzt4mKB5mENOr45XVI1wevLM/m
	 zKBvcRx0bJRoFSrho5Mno9KXbHwyMOweO6A+Yzv0Pd1x72dQMRL068s59gT1UHxzC3
	 Gds5p4lUUejXVmb+3VxvCgvyYvUo/s3LUkr0g2jhcTIL8WD3Vk9/ZBg6V7W6+zDFpg
	 G+i9Mx6Kykg3g==
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-50a5ee7e950so16762fac.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:07:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENcwnsR8kckh8yoRFKoFHOvW2NmaIe4IoTV85MIBb76AyBYXVaWWNhkL6mwPJwkgN92C0mjf7LXqMFpTx8fQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeHXgpvPqTB9DJR4MzaUC4Da8Sv3wbUlxC2PL/DfPhZWl10Obg
	tgpXcWROz7ExtnOUnD+6gMesqlwwhAs6SQ2C6Ds9ForuK0bCImGSf09dQ7TE/8XqtRXLv47DM+8
	lXGqyoFvY1RmdEhNwGFyH+8LDL/fzE90=
X-Received: by 2002:a05:6871:807:b0:4ba:3af1:7033 with SMTP id
 586e51a60fabf-508c64431ebmr3979050fac.42.1797455243381; Wed, 16 Dec 2026
 13:07:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital> <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:07:12 +0100
X-Gmail-Original-Message-ID: <CAL4Wiip0DjNydVcnx1aF5H6Y-1sMWV--DW0kae1FqxG9ba5vtw@mail.gmail.com>
X-Gm-Features: Aa3M54o92i48VDVH8ws2WJkTy6w1Xyh0HeTkPtXbcXMEXvQjDKemmKP7AYoin3c
Message-ID: <CAL4Wiip0DjNydVcnx1aF5H6Y-1sMWV--DW0kae1FqxG9ba5vtw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] selftests/net: packetdrill: add a TSecr test for
 ACKs of a request socket
To: tobias@hueske.digital
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 19:45, Tobias Wiesing via B4 Relay
<devnull+tobias.hueske.digital@kernel.org> a =C3=A9crit :
>
> From: Tobias Wiesing <tobias@hueske.digital>
>
> A request socket held in SYN_RECV by TCP_DEFER_ACCEPT answers a
> keepalive probe with an ACK that carries a new TSval. Data that echoes
> it must complete the connection.
>
> Without the previous patch the data is dropped and accept() returns
> EAGAIN, for ipv4, ipv4-mapped-ipv6 and ipv6.
>
> Signed-off-by: Tobias Wiesing <tobias@hueske.digital>
> ---

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
