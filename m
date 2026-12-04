Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409499;
	b=lNXWfEkjAyvrWtuux2+cPjNDs9RDKjesZlD5IavoJOkuSEjHAIswFvShCED3STQQvgRb
	 vZ58mNig0zFHxb1G/g2g8eRnY9mXYxXn7ZabgYyX0bIvXGcE91mUEuo6aohvwDQL+EYN1
	 vJh06jg8Xmm1uMpL75Jeulv4RwgsbYBJIHJMh1Yy3v+HizF4TnNPNs2eBXDmvf4DhhjVO
	 PmFtWJr8k/Ow7UopSrYtuMpDGXEO3ZODgW1ATG48cBSABrQeFzceLx1ujWH6knvQrqZ7u
	 e1qec/oWbgEX/Y7/b9nXruijsQi0TsWXYQtkj1enPwOJC7f1Cxx2KL6iwy+JhQhsMTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
	b=l+hxtnkMY1ie3Z9L4Pw8REzghI+V6Dx9qNctphPc0r14aw4DCtUz4pZVXTTfFWrQTqso
	 FvNrbK4JAy14XmO304wtriUE3VoHM9h7KIOY6uhBxrtmio2xqL5v18R7VVwgFFZA0nq9X
	 tZ9FDHrCDLxaNrR29ABQihffyYCOe1wcrF3K7Xm8zcGbm5Buv81lzltmnmefO64YeQyfL
	 T/qKheOwgvEVK5Z0fO2eCizIDeFbKHzm7MkmKSDtLSH1GPyFUM8bek/jv60MbzN+W1TcR
	 LVtWFVp+pegRmcpMNbpvYWcLom2jgBQy58LO5Yrt+7dYLpZDmshvPpqZ2z33KO5UKrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6620F606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6620F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXOFNuqZ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-194d0c31715so525c88.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:38:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409498; cv=none;
        d=google.com; s=arc-20260327;
        b=ifaEtJn7YpXLwS4sXYNzdVtFX9R2QdP3mRNRL3Tmeo6QMkGA7oYXyNETpw1/D7oqzP
         94WiaZ8EWor6WOWvDnCMePzX5LZvExr8kiuM4Lgn0ziJ3j9bWmCXmaOl7C40wp+HXHMk
         ZiRWcYRr/9HFlcYjbqmElmEfaqQurFa/r3xhqeyJ9nuoz9edWrfv6ufuWsLxWq7XnjV1
         ZYABqqE6X4Ce/NTIngFUCSfAus/JdvVC+W75CS6UkRUmTYAlRt6v3BLxbdDFU99wME8k
         kbRrpjKWq49OPuMFMX8tt+Yc+h5TL7MLff/OcIb4+4xvb8IPZuHKPZuRhm5wQbXF4EAD
         So9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        fh=1DiCoge4inxffw+omwdiacCn/3uP9Nc7mSmy4s9kjzQ=;
        b=e2+C9N5Me7PQYO2RA1fCWKmgB9P6eyQhpBIwgahlXSBxZkM4Z9cFGgxQWcUnzziKty
         cjLYL7y7odjvl4TGVMLilEWwxDPCJeLePrpFtN37Kmp9yEHPhmlzbc0nb6+3UukzhCAA
         XMfYzdvxOjLcdUmDOmVq23h5S7XCfIRYjG3yeWZzPSOOrD/gEaBYq9o4kqZ6CTRxMeMb
         NGg4geh+CexXuJuXH/59mrd/sAA5bm7hGq3fJRYh7Y7PTAX2MruIw2VxZEvVD2O02Yps
         RTHj8w66JwF0whOGESEWT3USI5a1e2Kfo+B5usstMHHm6AfSN+TR7UPbv5Ng5lztha93
         4Big==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409498; x=1797014298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=ZXOFNuqZ1Cs44daow3oW2M1/bnLuc9UpG8vGhx+sPUg2h5ICFBJZ5kNjbVLvauOypM
         OswzWNfA6jWM5iD4qNlxP09wg2FR5NKMcaNdKln5cQh65kgMDEu+ERjB6+HKkS2/GZeh
         /3Y0aEdN/Ua9MWodp1uSec3fmBDntx6KE7spd6XYRItzI1gDA3JjIc5af1GzQbj/XluL
         GM4T3+d29Gm7zX7UWiLJ9wxGeMzDjfNblioZAU/ZS595SAvzc0pKSI8M0Txxn6ObMdg4
         kwRDHwK144e8S/t9N2gKlo69SOjDj8F87b/LM2oYReCzEwtIW/uJT6sJQ5MfjxmcOBJ/
         60SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409498; x=1797014298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlT6szo4XzpAjUZc6TfXMPlKkDWhqvS7WLHTvuzJiaU=;
        b=tP+Ek9wLHOznB3vXpFwX7YUNpIYe/Phkas8sW51j3b6afmh/VhKvFpUR0vWdCOmicF
         34qkGcxo6VC6curyA/VUZuJlIPtvQLl2BSF6KaN3Qdw5QUBC1TLvb7eq0SE+Qtyr7EFl
         /dg0d0QdKLJ76vNPR23hPkrU45baiswdLSvDKJyhz2lC4rS0GH8l/fYwvv8UAGXYkSC7
         ZYAxE6BEEXbmursgvP/eRYsxmZ+VeSWSxlkov6lxIrWBdR5OcN5xo7+J/MGroNyDsXAx
         Kot50BUT4rf09Qihlj0qgGeQrVasT/S8C+y+mAjYA7d8ZwVU5Qm98z5mhi3NbJImH85g
         EiCg==
X-Forwarded-Encrypted: i=1; AL+hErFCXSMUznRDkIDYWNPbMlwARg1KUUnxoAIR9rZkHYS4FCjT+u2h1iQ2Vu6GlDgRVTWpeUo5OmrsLjNtRzQPc4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hzz8D0o5BBwTiVZiAbv1FsIloENrNVHUTLcv4JneBtUarNfJ4
	hXNcG1SlA42q8QHnpCIPwOhg7Bcq0omGC752VAt2MRX3QB4qKwH9J5RFl7VXZZLmoq041jyrhFN
	dr1yEEfYBOVi0sja7qdYX92J0JBJyC0Oed04Rgr01
X-Gm-Gg: AZFdTZelwKCLry6deZ1B/Ik9Q+2LgepzZhFAxZ6QOVj9F4/srP7aiHmbKIbqLq2KSh1
	/LylwGOJ+RU6nSbEwmttfjDwk+c/tNHwuDcmr/5OmiFIcFMaZHzlAeQ7YxvI1uZIwKEsYAJzPYN
	Qi8+NlgrEMgPQvbE3NRLvto/57hW2SyTFCbsZRN5eAqoImwJHevGP0HCt65FiRvpq+6GkSpNyfc
	E0ipc4rPRKXziMw0p18K9xoUPuq0GRIScyuodpocFxeS/0fjZ83wY+9vAh8Ec6+8QwU8Gpu85yb
	n7bkP2GZtjfjyXOTyjqhiMsnEWzC97GhLB43ecfcFSWNVQrxiws3pkyudKY4kitZ2ScW5Up78uD
	5EN6qOKt93wexGYPHtNsDTVJUcrI4B+xOk0dYLlh8t9jSc5zyzSsNW7n8Wradkaa8+FLqPrMK9a
	Zc8PSvzUrjjHpAH1/mmq9hdAhBnwXuePXxcc4eIEcS0jsYAEA=
X-Received: by 2002:a05:701a:c9d4:10b0:1b5:d73e:afbb with SMTP id
 a92af1059eb24-1b5deedb700mr31225c88.6.1796409497609; Fri, 04 Dec 2026
 10:38:17 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
In-Reply-To: <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:38:01 -0800
X-Gm-Features: Aa3M54p0N9FGbPiI3WdvAvbeY6nHyopToFd4AWzgulBlW-_uNbEnncyyWJI3758
Message-ID: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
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
> A reassembled skb keeps the head fragment's unreadable bit while chaining
> subsequent fragments onto frag_list. Upper-layer socket receive paths
> dispatch based on skb_frags_readable() of the head skb (for example,
> tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> tcp_recvmsg_dmabuf()), and require uniform readability across all
> frag_list entries. Mixing readable and unreadable fragments in the same
> reassembly queue (for example, when fragments split across a devmem queue
> and a normal queue, or when a size-threshold spill places only larger
> fragments in unreadable netmem) produces a mixed-readability reassembled
> skb that fails on delivery with -EFAULT or -ENODEV.
>
> Reject a fragment in inet_frag_queue_insert() when its readability
> differs from the fragments already in the queue, mirroring
> IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> fragments to reassemble. Also propagate head->unreadable to the wrapper
> skb allocated by inet_frag_reasm_prepare() when the first fragment
> already carries a frag_list.
>
> This issue was found by code inspection while developing per-socket
> devmem RX and reproduced and verified with the accompanying net_test
> KUnit tests.
>
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  include/net/inet_frag.h  |  1 +
>  net/ipv4/inet_fragment.c | 13 ++++++++++---
>  2 files changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> index c1fb419a9cf03..668cb042b36b3 100644
> --- a/include/net/inet_frag.h
> +++ b/include/net/inet_frag.h
> @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
>  #define IPFRAG_OVERLAP 2
>  #define IPFRAG_MIXED_SECPATH   3
>  #define IPFRAG_TOOBIG  4
> +#define IPFRAG_MIXED_READABILITY       5
>
>  /* Max sum of the truesize of fragments in a queue. This keeps the sums
>   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f330d0a398233..caf07cf1a411c 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c
> @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q=
, struct sk_buff *skb,
>  {
>         struct sk_buff *last =3D q->fragments_tail;
>
> -       /* The reassembled skb keeps the first fragment's secpath. */
> -       if (last && !secpath_equal(last, skb))
> -               return IPFRAG_MIXED_SECPATH;
> +       /* The reassembled skb keeps the first fragment's secpath and
> +        * readability state.
> +        */
> +       if (last) {
> +               if (!secpath_equal(last, skb))
> +                       return IPFRAG_MIXED_SECPATH;
> +               if (skb_frags_readable(last) !=3D skb_frags_readable(skb)=
)
> +                       return IPFRAG_MIXED_READABILITY;
> +       }
>

I think this regresses io_uring zcrx for fragmented TCP datagrams?
Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
-> io_zcrx_recv_frag() actually handles readability per-frag (it falls
back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
frag_list recursively. I don't think we want to regress that.

--=20
Thanks,
Mina
