Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455161;
	b=BNF7Tfu0YZURB9Ac6b1pFwCIJtni4BRyUd1fySV7JgF6MuYBjN1dVnaRuKA/2l73sf67
	 8It3WSPn3hrn6zDEGB2/vA+bonW9YBaT2srKza7LZC4+ky5mk2fRA6F3eBzIm252wZsWp
	 1jKKXHCaZ897Bm64F1PBr38825MNB3aSgCq3m1qmokv698Qnvoul3c5DP4TsuD3Eojj7O
	 5xegaKBeg5DFLOvBqUKvMrGQ8R5AwvF4BJ0RpU50q+Ur8Mzrdc9I+flE6y6w1AQ94a+rZ
	 9UL4wDj3/N6NJkzz5f5Agz587Cr7SlkQYNsvwlYMMDsKM7x9TZfyshMwiji7V6qVTBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455161;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	b=H5VjSyYfqDHoAY30NkldpXcI83VQVd9d4MMkND5QRW/q3o/0KAq7W6bnyq79IRXAT0hB
	 nHdMdqRww0kUF6emhgeRagwefNoalE2eBZQH9QsO2rr7kCmkn/aQIZjYUwjjAMwFyHPuw
	 GnQXtE9FA0I/ZYCYjyRNHyIXZiDH+CkI1367+UKZjkWOeX4wtM8mo9Zgthh4Y+82lQN94
	 Y+Vd65Ygv6Edh2Il/AYPPnmxSkG151RoPFOJZuHDysf5LPpUnBEBcsUoz92Se1EmgxDNo
	 vlfDCgXVaq5r1BzZVvMQXCabQqntjzI0y4hIWwSWr8kPLrhK8+l9TXcCt0BFjoYp3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035BF606E5C9
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9143E1F01565
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455160;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BH6nhqr2RBmzKb65xgLVZ+KJj2/vY/Ce/vuXSTudEaSvkdSIwl92UBJE2CZnhHcXU
	 3HCikSxeWpAMgORawgAewWrqH7eXmwN3MW2AhVvMp62/ZuWt4kzKBwmiT2jwABbZuM
	 KsRQ9qtk45efn0KOwsKtxJ2rXjcSPb7/6mapR759KPYaDCK4WxNmdvhSx25bJA/1dC
	 faGtJqAnIY2GMRYxhxEYLJsHEsxY4Yv0MBsra/0Iox4SBc21/LYULtr5cnXTBs+JUp
	 Xex04SANGk/RdtzF3muM/PxT8flcdrv3Q+TTalQGkJdtRQSBrN/r8Im2WheSzkbvIy
	 EcuG/fN5xuoZA==
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4b8587b395aso23196fac.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:06:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGSD3TDW8ooss0c7iRNFm4Sg5VrEyBZXVllk5MlaBtXwnsnlOwjzRiAuDt8K/bOGEf0Q9D6m08VvKfveOJsc7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzGPA0sQqmIjK8fCyyTQkCwNybwNUP/LULm4plSqIBw+vrHw52
	290g4HOIt+/ySPv8aXIxwa4bE7mhoBNlGWUDaGnKY9XJ4XVIpzRX8RGc18YGrBXWSPpOUymu2u5
	XzKvQ46q1jp3yU5Qi3HK5I0p6Mh+pJVQ=
X-Received: by 2002:a05:6870:7999:b0:485:d31b:775c with SMTP id
 586e51a60fabf-508c5483c75mr3775929fac.26.1797455159971; Wed, 16 Dec 2026
 13:05:59 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital> <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:05:48 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
X-Gm-Features: Aa3M54r7MZqhy11WCj44K9EVfVyzwc_X5Bn5W2LKFLulM-VKxohuAtgHkspWcvI
Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request socket
To: tobias@hueske.digital
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 19:45, Tobias Wiesing via B4 Relay
<devnull+tobias.hueske.digital@kernel.org> a =C3=A9crit :
>
> From: Tobias Wiesing <tobias@hueske.digital>
>
> Since commit 3ba075278c11 ("tcp: be less liberal in TSEcr received
> while in SYN_RECV state"), tcp_check_req() drops a segment whose TSecr
> is not between snt_tsval_first and snt_tsval_last, the TSvals of the
> SYNACKs sent. A request socket also sends ACKs: for an out-of-window or
> PAWS-rejected segment, and as the challenge ACK on such a drop. These
> carry the current TSval, which is not recorded. A peer that echoes it
> is then dropped (TcpExtTSEcrRejected) until it retransmits with an
> older TSecr after the next SYNACK.
>
> Without TCP_DEFER_ACCEPT the request rarely outlives the third ACK, and
> the next SYNACK retransmit follows soon. With it, the bare third ACK is
> dropped, the request stays in SYN_RECV and no SYNACK is retransmitted
> before the defer period ends. A client that sends a keepalive probe on
> the idle connection gets such an ACK, and its first request is not
> taken before its first retransmit after that SYNACK, which comes 31 s
> after the connect for TCP_DEFER_ACCEPT of 30 s, Apache's default on
> Linux.
>
> A listener with TCP_DEFER_ACCEPT of 30 s, a client with SO_KEEPALIVE
> and TCP_KEEPIDLE of 2 s that sends its request after 4 s idle, on
> 7.4-rc7:
>
>   before: request read after 52.75 s, TcpExtTSEcrRejected +9
>   after:  request read after  0.02 s, TcpExtTSEcrRejected +0
>
> Record the TSval of these ACKs in snt_tsval_last. The accepted range
> stays between the first SYNACK and now, which SYNACK retransmits reach
> as well. A reqsk ACK that races a SYNACK retransmit may store the older
> of two TSvals; the echo of the newer one is then dropped once, as with
> two racing SYNACKs today.
>
> Fixes: 3ba075278c11 ("tcp: be less liberal in TSEcr received while in SYN=
_RECV state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tobias Wiesing <tobias@hueske.digital>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

Thanks.
