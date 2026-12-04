Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409119;
	b=VH7GN6yJ//7GrzrzRFHcpTsFhaTxa2JZR/UithqPM+BShnk8gFqHvrPnl2vrtzP+6M6t
	 OLbUeT33Za4JoP5OIKg0ve7MtcPZTEeAX8HjU8LNVfxCPR6ZX8CfvzBqNwBP4tmWqCq+M
	 9nzc+18Uz5GZ7TPhAWPmVurHvWVFWsppP8lnj5ydhTx4mWJz8CIFFxzdOL0nw5ar0ILBM
	 kja3MXRaG2uOFcNXGtAZnzxgR1MkcdgMhjToZ0EGqbNUMn4n7MJRPFeHndLj4oDO5avV5
	 SLycQoshXFKvimPyK08mDE3SU2dwW+hkCZHgftRWuvRxN36b4S+GEsz5nST21D5ISOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
	b=o+MeURdQNhvHejlWAtRoVKCc32XAjyjpdMdB43fRhQrPHcRE1gicucYCvU8SY6tJu6F1
	 hVbS70nXC4l6G/3ZkOTogi2aKhopBkQ6L35dZC1iOzz97dhecrV2cUDuulvsXra1ysD6M
	 C8K94mFkPjhjZnI35i4+Sc0Yn0WOzqzY/5cj9/tZF5KYemKKAKWPCNu+cUeMDkogW1NPP
	 HESE7FkY6Cv1/x1MtdfCaWCcpvTNtEDtLQikAG2pRvboRwMLat/z4kAVRIKOD1Kl4ECec
	 v768exMdkcxWHKhEy986b6UwN72Zqa8EZE7SIh+bhkOSAD6av7MIn9aqz977sJvBtVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891DB606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B9z3gmz4
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so713a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409118; cv=none;
        d=google.com; s=arc-20260327;
        b=qOKAEjTlGcRsCAjMCnjxL6jzTe62fHQZNJ61IHNnd27rCgXLrNTPEPuptHkKCqsbWW
         UohUECIelcWqEMlMSvNwt2AV7g78uJ1JR6o/1ZLt+4d+kb3udaSuTxjIpiLFd3RKM846
         GOu5ZJ2s0kjla1fFcekiI53yfS0s0w+gJk2R1Ia7hna9axolv+tjHUS3ZS6SCavbCL9W
         MBHWYWyJ/itylpOAnFrxXvHuj/aCsPbMazVrEDvj+LqeYcEIUC1bcKc3JIZx3uMzr4mL
         U+l9GmTd7SGorAUBezkdAg7xXcM1WIFopPxL+8NhHVmJ+H3hhMbLFWI+tRUnASYa+9lx
         DXCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        fh=FaShjpZ+XjtJvwkIcGeGvEHggTNKrO8vsgiRtVIWNmQ=;
        b=SSa0+0YwnGUecFVYCcyviHgDu+bkZBWuDpZnlaoSp5pi9zcBOdtqDV5b2XuIj6QrVO
         STi80vu7z8snwWUm8HSYZ3zbptWo5s81xChCefGHmaiGYleNQQx9cn2tmm164GgiOub0
         EimVmsrhJGcK9DYxvw0eZEYIi7+WOo+Y5UBIZWhnsmNosxICSTQ/W/HkNOO6D5KtXjF+
         MN6FjdPV7lWNU+j1wJ8Sx8KnUKGRxkVTO+MLT/UB7stZ5NaSWwd1KubjiAOxJKe/MOsB
         3ywEEjW1F4HYHlCiVQOV7XwWG4DdqsMA1F4rK/eLYIaMNhAHd3O/domMkKURO6cNPuUE
         HwTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409118; x=1797013918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=B9z3gmz4vQMr48J+bPc/g5j3f6IVcVAXTreiCgPliXHMfsTpf0bgBW23hSTmd6AIbN
         U2Xxb8aOSx6KmJGeXBVkncUd7V/NqCbXxWvShV1BwNH3WqK2G9cTu82CgensybVfK4U0
         /n0IPYOkwZcefVo7UqqCMi/8ocq6v1J0HnFoCnialoLIUPE31EQPuQQ6lLj9xOS2Tbho
         a9BmujBYn2Rj4ILTDGFAO4laeo+n/8L5hNSa0DYpcCt+eB8xmI5EK0CuBckCMznNKmBV
         tuPVAjZ8M3KZNisrRGGsfhYRXZe2V7MwndMsrgS8igojGWeSVbgEmK/VnTwYyj6WKwu5
         3RhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409118; x=1797013918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Tizak8JSe2VCE/NJaN3RIzod17IIZYXX9oDX4GIhEo=;
        b=sA8B7BC+YJGY/a1axZ0O7NskvBlqpzYzN2STHNN/ild3/bX16/vHH7GtG3cQCZQ21O
         54JcGQzubjxOmSEilAXBODwmNyy6FIDOlV4A3gP57EwPC4bQVtuGmFQ+oNjqOB+5Clqk
         Uz82AlAYI0CkU3ov72YWKNm7jeYlqWVRTPzBeFhBGrcL4OulcjgH1WO1CHnaxQrV/827
         uCQKQv8vtc2RKzkAKM1EQUeRgWfSEYLcZ4sYkYkdqszBgYuT2hu4z/I2ErkyzwRndaWC
         xSNK0Y3Wz5Un0ecLqbYrhgS3Gs9n6v6ixVGSLt308vRqx63BABtQJBBxcE0g9yt//e3M
         KDOg==
X-Forwarded-Encrypted: i=1; AL+hErFCs/vjFwsKxoUT/4equo1RyCi0uBL1Y1LCjN88o7HP8DwOAdobj7Uq5H6F2514GFWbucRVkt+TVv4aHwsLgSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yVL+fiPZpD1PPu/d4g57csU467qpyHwok/A8BLFQfIJ3iO5pn
	OemTcEaWpE7W/6gj2hbJkH+dyfmOrEyugTye8LLzOoiJveKLsBrtGQFDI/q3llLfuR/1SNYsdWK
	NzfgtpixZqb13nFWe3FBgeZXaHO8PvlcRaebzhLtz
X-Gm-Gg: AZFdTZctFg63oXZoRWBLEztbafvJcgAqIWMGK8+gWOI3jt9tqVZcZAMKigCSHyx344e
	dfUPJJ+bN7ci0XNm+PKJuismGvOaNuXGjajnrSgpkh8Gdra2AYfaleJ1eRJtX8AW/2HO31yAcem
	BxjyXcmssBJIj6BC4cXktOs0gZzfs13gd9x8Iu1xpkg6Fi2EgsNk8HIrnfwPfA/eky+pSrp9KTJ
	0ydf1QQePCIpKj7qPO4Hq0qT7SROefkbml7NUeNE5LvjJB2Jx3lUkK6S9LnstosG/2yq5hYvY5F
	TEQkQI8FVfaQRIYWkYH2HiN8azQyR4WYfT5eolsuk4pozmZcX5YoUeGvIy/bZUrG0WaFtYcoAo2
	WzIUwCWFl1I2t1pQ0SnDkNXdVj1JdXYN+9VRTg5tVfY+y8oeHcmMEHnS5taNau5PDmwLFBZ1w+d
	QlFLC/Mn1yMFWqorO3hXVMsUJJCnWZg2J3RUj7Kk+Qc1V81A0=
X-Received: by 2002:a05:6402:42c6:b0:6bb:1279:5758 with SMTP id
 4fb4d7f45d1cf-6bcd91bc719mr2241a12.2.1796409117533; Fri, 04 Dec 2026 10:31:57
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
References: <cover.1796329894.git.tavip@google.com> <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
In-Reply-To: <41de63c5230452217a068a60a554a4d50b6ce616.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:31:45 -0800
X-Gm-Features: Aa3M54pOmonjaVeAiLCHMYRdWm2PT0TwfU7LWj2oJFBSqsRmwbigNYVS0FNVges
Message-ID: <CAHS8izPfPD1y5Ngiaj2aroZM=POcVe2RY9UyJS9xaXteTojkww@mail.gmail.com>
Subject: Re: [PATCH net 01/10] net: gro: free skb on napi_frags_skb() header
 pull failure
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
> When skb_gro_header_slow() fails to pull the Ethernet header in
> napi_frags_skb() (for instance on an unreadable net_iov fragment without
> a linear header, or a short/malformed packet), the skb still has its
> attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
> on this error path caches the dirty skb back onto napi->skb without
> releasing or clearing its fragments, leaking attached fragments and
> corrupting length metadata for the next napi_get_frags() call. In
> addition, napi_gro_frags() passes the resulting NULL skb straight into
> trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
> pointer.
>
> Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
> so attached fragments are released cleanly with their original recycling
> state intact, and return GRO_CONSUMED in napi_gro_frags() when
> napi_frags_skb() returns NULL.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
> Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
