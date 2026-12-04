Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409872;
	b=Hcm+qeCpkb3l/fEOl3/0dPKp0svDniJ8y4vYVZV5rj0dchU64vyddkkTZIEl4rNgHlj/
	 YxI67DmUFXt1YehlTIwDcIs09ZNMotnPzoNoPCuZIvO9AFVRirzt+eT1KymMgjtuqWwPQ
	 uVGg4bPdeLNy1jBL9FxonyQaD0LWXwpV82HYSQlTuJ2DVquo9pBn7FTsyZtlKFjYHz9zL
	 Ta2qUuusxooxiMBBXf7hNTJO4LAIM1GL5OZoqaoITENIH86bkHjcHmpaa/oSxsJSgxj24
	 zk5QIzvXFFC7DrsIw6An1wOy40gfmuVR/yXxwoBIVbMxmNOKbmCdp/xAdeWRpFd/+VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
	b=pt6TsiVgKzfcZQCrRNAXhRf5uUX1WYN0I+DhGdtsclgfe7EnKeJ3KC34cb9dLu3NYg6g
	 Knlegx2v/nrscsoTX9IVbHHSQ1tZ9nb1rQHIaL+GA6G6KqYDQMq82IkacTmI+Pvgge176
	 +6ULnXOwuSWKq+fNJnPiJceaHFRdaWdLYCmDO1DJiO/nGOdIAHN92DfIZtrMAnF2nJdD1
	 YaxboavVXDpKUlfyuj7TGVRT9spzVhi7aBfvjAsKTqJZpCD5tWIAoVTTRROieufuDCLTA
	 eZq22rZp6jE30F4jhXn180bYgHSnpGrslfiUewaTXp54NkFl50xwQk+Gqe5lbtCPxqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45570606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45570606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5KeOah
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so864a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409871; cv=none;
        d=google.com; s=arc-20260327;
        b=eGx0a8gm0PF0DReYxwK2TbvywLtf6tvKST+1zEWg82yq20vyEiYxmjN+ev87mTz+to
         +VuH1SOAAdKx2rMDQJAQEL2O61Y4K0mGz2BXUlXkBMq63/d8T3iTBT7VBwpUoSSkHkI9
         koMMxdBm1Rlmv2Win380p08JeNmeRL3aXVgUXMxd2ieDbaOBS+/9sTJ8+7vJHtLlbN8L
         X4kJjRVBckxfQ6D6wnT/XDAaM+qVvoBjH3RRN6bUWoCnOT90ue8lXQAtnocw6lgHXcho
         vIL6+33dNsXCyNIJYipGJkNftF3cdqNzl5HGsFn7fDZzzAziH1lf3YTp9Sn6YlMru9q0
         Bdlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        fh=GHig8HKwAzr8gHOIg///1R3Psk6vHRCG+FE3EcOJ7c8=;
        b=KH5rrw11jKPvF7ElYa3TT5Fv+7iKkaghTVBuJk4luvrHwGXOev0sAvLikNOb310y71
         GY/rKtmtY7CkgF+DHNYFrEcySigJffXioMlWESy0Z2AheH/bUlBLVy619W5GsD7igrjJ
         RRm/U+QwwPQYTsQWPCRngHlw7MT71m5jU7kIPjnduWThNNMocEMjET3tEm4GXF9yjpxt
         n/pAFMGljq606dMbf8SbZTozf0nCQN6AYiMgRtvqNY/UNcghrnG+1dt67oKhgtIRU+9t
         98FoI9Gg+8Hg8/yOAmaEvVNKHhUYV4CuXQMqNpOgbKAC/BgOIqD9Kq/BwZSGSTmtqz97
         KsVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409871; x=1797014671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=Dw5KeOahmnGi+Wz1EJICH1Tx+3BuEPg4q3MuxZY0YkM6/Kb0tueLpn1KcEbhuq8e9K
         riazOCfyYGwTGWca++QFw7WSfWJr0sTOlLj6h+vk7Bn/onzU9TE0NslEvzICue6mId2f
         Lwcyd7buOJyr6cpnrWVXH2RnVI6puY+CF76jRMqAdJV4msW+cm3D+X6N+jHkpqQH9XqW
         HquXwqngrqDZj0GTndubnjYxToSUYWADCTh82HUqI5fKxGkByx7P7yiw7Y00vEOjK34B
         vWX0CruCk1hnENqO4HLQoIQ4ZmoG0MNvpCDewfEOr8b+JOS0nJrJCi9fHInhLGYWFshT
         Vsug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409871; x=1797014671;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc0qguF6R9VVnJDgzq57H8c4g/zM+nIBF7Vx8OgVwCg=;
        b=kfcoz2RH0fmpc1M0tMiG+EZ5sKg96K/eQmoVzflP8Kf/cOw1GD/Vh/HDwZ+Jss5uLy
         fEqTSFYtCST8Tmjirv2CSueZi43JK1SnJta4jmvx2TXNJGYjnRXjHEBtsKtFc1//5iKl
         0be3N+EdXrdL1KhV7wE02NN7SWPEJKfh3xhc+MwhcV1aGqkMER+bM4jbJHPYiYz36z5D
         ug8n7CztmuZU8uL0ztuL1MANYzBtxEXwXcLQO7kLic6/65aK7bUdKXhr8oI0TYUOUDsP
         fSQF8t5rI4eK5TSYV1qsCalv+vKAT5ozZXpkXuVVGfNqBgVF8y9t5isetA4EN5DsCsEU
         3eiA==
X-Forwarded-Encrypted: i=1; AL+hErEOLK6Hy5tQ8v8Vbgeg0z521jlej3mRIXf/sHk6AkwUyvICG6rIFxtSNbpY+UlOMghKHj7VrvRJ++R8YmTMHk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+evp+YhGYOiue/CE+ERHDL2whulO7Z53lF/g/mwTv40+FnXww
	SPjy3u16/iXjlL29YkUoaOZrPKLfTVrBr5j77i8MKO3Gy7yOplX/7vJE4VBqwdtCa94Kt7uv+az
	OYsMeomLfAS7EUQfDh7Q5dxQED6cXo0cOL8viTKjT
X-Gm-Gg: AZFdTZeQKiptQcTEivXFM7aRVil1pp/3RAceS4kbR91nyCtjTwwYlTjI1K8Y8J2xFzP
	j0lTiIQF639Y/J+kGp4IU2ztiVgzXUTN7PLfvHT8IQwBpvqkHSTU3ek3TAEU2gfKOEx+xookWO8
	54VgZcG+5MAXRtjxzB0QhVsb/t18w2iBxvH69rH1n9RmbT6sSw09F/YP5/2WWrKdxHpzbk/LmNC
	QDdKrLGbA28pWR9yax/Cd39+PCsfOF53Ww9MCS985mIOtQh0//AzwGzCvWfRAqP3Ttf+Lkb2ARx
	H+ikwAxOjy4TDXagFYEjIB2AqV8WEHy2B0B4M99USV9mjGhwFXLt0CdTKQBmHP35ZGOwJt9b3In
	FV96EbPYBlqZbkNokMCqNigrsv/Bd3IEtcXKFalL1bOzOdCrmbgMRandN2FA+a9E2gNpHNTxWZs
	AWLKh/P0WzpGxzcHWqODGvNlX78dp1LvEvQACNrUoWIH6X8oY=
X-Received: by 2002:a05:6402:c9e5:b0:6b7:91a7:a637 with SMTP id
 4fb4d7f45d1cf-6bcd92cda85mr1446a12.6.1796409870239; Fri, 04 Dec 2026 10:44:30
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
References: <cover.1796329894.git.tavip@google.com> <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
In-Reply-To: <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:44:18 -0800
X-Gm-Features: Aa3M54qqU9hYHbRwXzCOGPR3xL6m6v6JFIFOHjLGE62Zd1q_XcWkTLonkXePz1M
Message-ID: <CAHS8izMXVVtucxWrAn5RWsV8Rw2=SNep8JWtp3b16yjqUEh=yw@mail.gmail.com>
Subject: Re: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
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
> Software kTLS receive parses and decrypts TLS records on the CPU,
> assuming queued fragments are readable struct pages. If TLS_RX is
> configured on a socket with unreadable net_iov data in its receive queue
> (or receiving from a devmem RX queue), tls_strp either anchors unreadable
> skbs for CPU decryption or triggers warnings and advances skb lengths
> over uninitialized memory when skb_copy_bits() fails.
>
> Reject unreadable skbs in tls_strp queue validation and abort stream
> parsing cleanly with -EFAULT if unreadable fragments are encountered.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying devmem.py
> selftests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/tls/tls_strp.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
> index 53d3256d0114a..a9e49384a1692 100644
> --- a/net/tls/tls_strp.c
> +++ b/net/tls/tls_strp.c
> @@ -45,6 +45,11 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct s=
k_buff *in_skb,
>         struct sk_buff *skb;
>         int i, err;
>
> +       if (unlikely(!skb_frags_readable(in_skb))) {
> +               tls_strp_abort_strp(strp, -EFAULT);
> +               return NULL;
> +       }
> +

Honestly I think these explicity checks in relatively high-level
functions, I don't like.

I think in this case for example the real problem is that
skb_copy_bits is failing. Lets make this call site handle a generic
failure instead of explicitily checking readability.

Probably something similar should happen in all the other callers. I
think the call site should detect some skb helper failing, not
checking explicitly for readability.

--=20
Thanks,
Mina
