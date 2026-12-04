Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409166;
	b=QW4NbfuN6LJKkne0nYrTttIOXWrqOqWHBmkY78cwBlhRGbBDh2TjFOQ1xYk6os0iQc1c
	 OblSP3c47spna4zIIO14VTjJggMkv25w+8SexkP3URWUUHapk0YLlMQfW1caSnuvi7kaa
	 b7bmW5i9MmpDm6E5fruo+eqLiEmCvnYCL3xQlKsrRwN/oPInyXM2NfB1FxOvB4I2Ua3Tr
	 ibAjZOZkSAy4h9plgrRJz5GZHElNCg2MdXKix+gwu4HxVpvQrtfA+ePhGyDivkCTYcU8A
	 ksFoI46KMRR+QVO+eEFieheKrmeR4Q/H9FDH3AYNHci3xxuCYDjFK8GAzbRJlIGrVEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
	b=czAuSYk4pmWfcSB3PImJEukLtpYwR2RjnN8JgsBzHArzFz0t8m20u03UzM+eJEOC7kXn
	 n2uOGgNg9ceW2g9di0/txVCEehZL0ZpzS8P8aiEgrXa/0DKgqgoH8Nfjv8SbxuFd5hrEg
	 B+P7sEw/1z7SHyvQOefkjLZmsHfOFQWV1QUzXt/MyZNQw1fpBKz3Aqlg0acu/rX9pqav7
	 9rouPw0tGRC4Uu1eB1HjlKDnKff6ksAGLkWVJO4WHxfTevOZgSRl8ZM8WohfaPqZoABcj
	 PuhmdOQj8zJdoJ0ySUbgG60+BxMOxeWJHH27m7zC6c6IpCXolhhSnLJP4am0dfRusSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F4606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WPXGQ3hx
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so591a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409164; cv=none;
        d=google.com; s=arc-20260327;
        b=c1ahks61zVuFpv5weGX5FknRnD6IuS82ys9ik/AtZxlgovKHl3HLL+RKxQg8OYBC2/
         HCstq6V7cCknOBIGBCyVXVsMxb3YoXoas4xz+oqF3yBUZl6/SMNdgc111TLKqZTRvZN1
         YZao0dwaOO8poVf7giE4xgoQh5c38TN6Q9XIzsroYUuoAlqih6SBPG/tZL5G2iga++Ed
         Et3GaZHWk8eAap5STsDc4clGZZlmtcvod5phy7PD1Um0HslYw70/FJCwqsgy/Lju7rg6
         c0BaOltNPe4BXw7hPVTn48wUQqaGnZZrfwFVlbw3udzHl8hiUOSYwoNAsN7mRi2KUnVr
         jNOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        fh=FmpyVBCJngw+qas31PSDrgnRMK+8pUa5Prp/kKDy7ys=;
        b=DD0CCm/ExBeOBQdpT+/UaC5LMsK0qFKsSx1Rq2HsqDHt6DKqHziw2f4vXBa8BmXGI8
         EuvZUasz4pL+ljI77o1taaVVtNmlXfe7Sj63kdgQ3S1P/JXUV/48O6DwpqJyViYYUuGW
         qoHoIJRHLCpCJxBRAdwGqvl38kwYkk+4Q+cGf3RptWcdHN7UhqExDLNZCalLwQx8O4Vq
         HiU7PdsIle34h7hm+mvOFpor6WzxxDFiQHj59WM21V0u96zgPdbtiZRb4tOo9ut4ReBS
         DmvtYuF1PytDDVR/CTmP0PZjA0kgAAX3KuBxKUTpEmoZi7MuoG2Jucr3R9+kU5LGNFjT
         AfjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409164; x=1797013964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=WPXGQ3hxOZje5TDmQI8l4GlLzI/inIjUWjDTiczV0l1VeYuSDW1hRBLdzaIT4P3E64
         6C/L7lltIOQb9xWTbpQS4rlTjg4+TVqfy28ojXP67Pph6ORgLzCS4riBjN0b8wovqYr2
         DXQA+Fpi3e9kdMfdEth7PeJtk9SuANvbrp30CEjX7cf3ZHOrRfGoQB1DjtwgHYvhMwiB
         7J59uZwqT6zfAJxo5m6ous7ttHnt7Yr+9RNuQQPO0j6njitRtdqbGbjIaDFNISECZzvk
         iONv53ESW9ov6WbcXbGBXdmuSyuS/glRzAuW5j5cmtd2ATPYOpcnLQksJzVBMXVkMOK1
         BzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409164; x=1797013964;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i05hiOgsQoNRRZR9tIGJRQ6QOI0MT0sJjheix72uSLY=;
        b=tEiFF7L2vjSqwFYzhcRqnvcSkeetajThIyBBF+GG8YYFCcRgPDocSEXcDQmPON0WoH
         0s2U9jb2qX1bEPgXcuvSiZ06IeAWWW53vjeJxEr81xRFb1yV8QqjN+H+csBKPKXd8SxX
         E03RiCrm48L2X6wHxMU4rKcCxTikPVTVrSmYilGbxgugJwVFDLL74WosaLgwi7EASG/r
         ZeRmBHpJ5NF9ZnGpEBopwsWakyCZGF7LUomS7u4TmZRgFNS9QlLrDofjCDQaH9I23xv9
         Fz3GEweT6Q0OWAgDqpXMocyt8R3zHsZy4ZsGQMXII8OOysEX+VQoc+VqhT5XSNlvZ+G0
         JREg==
X-Forwarded-Encrypted: i=1; AL+hErEnurDrSabLk+ZUMyTzZXYYImaXcKmKHQPvgpcNEWW0eGIrCBzDxZfr+lXywKb5A1nmc/gMu77gFH8kvThnKOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WSgzTP3DcgUebJAzg7pI1UBvAN38VT4tELl+IUH4g0DJWs89K
	66EP7iYLx6kUUX37DMNbyuL8WAU+4RybGWoZsHpcnm9u9AXDsvBqTUwnOmLP3BOM0BWixnlyrus
	9bM4LB4fcUyhL4wzhH7Tbm8jZFlDFfqjbpu/pSI2R
X-Gm-Gg: AZFdTZe+ofkiDabYwer3zNP9kXo2j6alR0MX53F8tkJFUZMXhCldS0kP14PGL8NP2oB
	ymy9PiFUc89aGD7UG/TuNe2DCgnBDJrJIq9MIXQu3zToX3AKo0+KLgzzu43X/Q9kLLlRriGZvPB
	eMI95ZShg6xgxE7QZ7MF09j8+Q1lKE397XIKnsgQJP0QO0ns0WHY3gI5VXVjdVYPzOF3kWhxAln
	N+dXyKc+wJOzME6HMsrJcKH3tk5VhUxEfFK31ElXsdyMV0gUBQTo1gmBsCPue/fBy65q32sW2yE
	8x2R11uN/UDhN9XrUvo78DPi4JpHJri1Fd8RRaoL3YUdhAHvcQu5TJ/J6s2RNLl2lrxoZRuyTXb
	EoSXjJCjkEpA3G9DWjKNrGVCJSdYM7uLVQKk2kHZ0fz4/1Hav9ngjbMRNxINDyKSYLfrNu3Q5vf
	zrOo656V+88uUROCIdIIzoX1VYBB0/xGegGcNB9qwFQRjouGA=
X-Received: by 2002:a05:6402:4593:b0:6bc:c262:802c with SMTP id
 4fb4d7f45d1cf-6bcd85cec7dmr7277a12.31.1796409163653; Fri, 04 Dec 2026
 10:32:43 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
In-Reply-To: <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:32:32 -0800
X-Gm-Features: Aa3M54qei4p4hCn-rbgAtkmQ4HuOl2Ih6SBrDQ2UH4Xd3swYWvnW33WjQMT_vFs
Message-ID: <CAHS8izPSM_EZhCXePdDMcgMck_0+_Pt1HcjDykrUGERYhdueCg@mail.gmail.com>
Subject: Re: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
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
> Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
> fragmentless head sk_buff on napi->skb whenever incoming fragments merge
> into an existing GRO flow. When an unreadable or page_pool-backed skb is
> cached and later reused for a normal readable packet (for instance across
> queue reconfiguration or shared NAPI instances), leaving skb->unreadable
> and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
> packets, corrupting readability checks and causing skb_gro_receive() to
> refuse GRO merges due to mismatched pp_recycle state.
>
> Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/net/core/gro.c b/net/core/gro.c
> index fb730017fd3ba..c1d07bca1b4eb 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, =
struct sk_buff *skb)
>
>         skb->encapsulation =3D 0;
>         skb->ip_summed =3D CHECKSUM_NONE;
> +       skb->unreadable =3D 0;
> +       skb->pp_recycle =3D 0;
>

LGTM for napi_reuse_skb() =E2=80=94 definitely needed (e.g. gve_rx_dqo can =
reuse
napi_get_frags() on copy-on-demand without marking pp_recycle).

Side note while we're in gro.c: AFAICT skb_gro_receive() (and
gro_list_prepare()) only checks p->pp_recycle !=3D skb->pp_recycle and
doesn't check skb_frags_readable(p) !=3D skb_frags_readable(skb). If a
shared NAPI or driver ever puts readable pp_recycle=3D1 and unreadable
pp_recycle=3D1 segments of the same flow through GRO, they could still get
merged into a mixed-readability skb/frag_list (which also matters for
patch 5). Probably worth a separate check in skb_gro_receive() too.

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
