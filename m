Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418609;
	b=jGjZb1tYxK9uuuprgDUO8UL2OjwUayWtcgugUy9Yut3o5fjeXycBrb0W0yQQjaZCL9O/
	 Jvq8bRqAkTyusfGSDq2D176BIc9qJrcIhxffIdDnXbMZufly5FIyrZcKqxf+go4KCfPjB
	 98KMug6Fmaf4LYB9QNx5B8d0Z2I38kox/85H5g0DuHBjhlbmMng7x3lReDv8xYReBIihb
	 JWnSPb1jSHWp/MAl9Cq+xkyjH+O1JwePlHc/3Y6hTJy0R9bE/4f3GUPuk9mpv+4+bGtrV
	 szRhZmUAhbm+jyMRnN9BrY6JlmoyZsF2vV/zJblhIr7MK7+uSAuhYszCO7Kr6JLfk6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
	b=0bP+HHQu5Bi/jho2lgGidvQveeCGRKEeGG31WAn4xlqZNFDKNlGAF4OgY7l0WDT/wsCR
	 dFDSSgOvxgCDfv5mGILUtApxz8+2bhw8aNPwe4W3KlyHFLb+UDaAhYMeVlUzx9zTAfwdA
	 NGlMH/z+LPJ915MHZyrnwsmkOdU91N3cDARcZ56uWY1nszgiCrYj2KAytjS1dALHRasAJ
	 bXr2jjrF51WCF9S00ucU53+ee4SHg9sOY38cw0AdBkCLy5ycKpPeaxTwUmN1WGpetndnU
	 /VRrCQrlnCnbVGsB7GPu3IZqj1pKwnMIxWmpyM7ozUJPoxpkNjFYYWSUdlyGPbaSi9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC4F606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 21:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C3kTZLbw
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so470a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 13:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796418607; cv=none;
        d=google.com; s=arc-20260327;
        b=IQExvths86T1UCVtaNbKpKwagnjBS4cyR7UBQv23P5t1nhA5+JL1pC7rRorzjijARX
         P/qitD2+wjMTbwhjuY6Fulum6KhaIUJkDzC0sD081pbpw4plHZZbSK70BlGM7cZhWsmJ
         pjbKE9I7YYkjNeNrUoxg8KuZNnzLfFKn2ZYnoVRp+vnPIfWgYMzwXQKz19/lHNXgI/fg
         Jj8pEr9NktqoymIraFytcnTX3x4xxdgeBIrsIk/KhU5/PhOklRgMl2+HbB++Spe6Dali
         HJy+fWBvjxYNQKPd3h5fCnctUj9N0/c/PMApcg0lyjSTItrJX1bJvI30xDYP8BW2zXSy
         AcsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        fh=dEF8MDiqBlmsUofT+2CXnjLXQ8Q2yKuZI+WF6rfjWiw=;
        b=MnaG8UQH/M4GW5HrpIuGC9vnhUcq7KYA/jWb9NBG6vYiUIVjRr1/xn38wxNtxPOgoj
         cpn0iscm3TYpzSCAmCqo0LrufKDQtBynRsDhph4q56uPfug8+fy7mkUoLvbmQUqaDa3X
         i6lJkzWDcmFIR0Sw1oyw46VR2VANa1KXayjjttHHox4U2nIY83vWTBCjyBiqGuW4Yz2A
         ve34YAKG9NhBsBSWbl49fyaY7Dtg42rHqVcl0m5RIJ2UNNQhGMZwOPXaL9ym7KZvyrGq
         PlkuGWyH5Wj26oVp3fWQNjlSEg3EPpLkQzeHJlKFsSf2iA0J8KEChfrzmliakgS9y3iX
         65oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796418607; x=1797023407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=C3kTZLbwYwaG9XKcrA5BWtrmN8MvwUfcLlZgO2h2oeY/OqvkB4Fhpyve7zvIdHigNm
         SY8ObNrlxlpgq67IAt1IzeqSe2/c7fQSb8Ci5kftRdtFjfILlQtbFu3IgC9wfUban2ee
         tm4Iej/ME/hQOSUOcsrRoSyO76oTzAgWnsIMVzhrDctxpSIs6XVkEERSV0yPGU3fA+wd
         JlwQotY37LMvEXM9LxzU2hz4aU1anTxgmeQX8OZFvJUD0TfeEtdKVaQ8LJB7ZdMZRPd4
         Fp6Z/eHKs9dRKnHNks0YvDUbtkyCtjzdU7ZEQePcmQ10cuo5PHZstf13ZPh5XQSIL5nq
         AJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418607; x=1797023407;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DRL1WIXsTEoByAIyjnIU//AhXyK9Afsn4IoPeIzCwEg=;
        b=rsMD7TxtNzO9vOMKkpd6KmS5HlL8ZSJK77QsCYRXIK4Hk8dK7pvpe7Jo/AgXRLYebP
         kB2C/iJTd8vHAyAiPoNikcsoPqGdTMqjdhH9ISXtbzWiOjTnVqNuJ8xHuPo1pEhn31lO
         ZOZwmk1wdQ9FWFfvcjBhzD7r/+fcZY6wzKfaSWTPK1Bshn0l+BeLUWo4Uc2PejSlTYpx
         DG0tF5H3P+fwSkMCyJC++MOWM42Th50lqjDXOZXv7Jf3dpYITL+7WINvyFnwIkjbQoR9
         rkVQOt3dH+nt2NeLuOruE69M99pVSH/2c7RCVEcOct173zTKBuMDENSJNILj6aRlqKJx
         lWZg==
X-Forwarded-Encrypted: i=1; AL+hErEajm81JBdWpmRSAYwYvgKOjr5VlQ7G/TQk4DC73r+17a1hVduxwOr1xH1/y6vXc2yNfzhz16ZLC2pVFmE7FdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY813rOb1Rj4dDWPBmuqU3X65q0AVR5wlvXoRSmUeEivsPtByk
	tc10IELjnFFMjQbRbO4GegUusIb64w47gJZmbCloCKUMPB9LqsW6IWahtqAgMB9xOp0s+EoL4ls
	3CEt0wSV6VQNKuaCAHfy4F90YFVtOJ636gRE7a0gm
X-Gm-Gg: AZFdTZf846bIjJ6sVyIX/dXbPMEk0dU3egWIAiGioOwA0DuSf4hckBbIPb3owKkwwtS
	BFT24lRgEXyy7LMsSnWfPjc2YVitzr8j9+ZEHs06+llhSLXXB9ARmTZAroB5v/XFpuVkypB4oLu
	+L/HbgPGvQhIlGKsu1CyZa8GakIoPIxNvX12T3I1+vZ+jsxJWLamAYkafdonb57mq/suymIyw4v
	T+hbzt2JJewiravMZscxwz+jtACq+Y/Onrkp7VjK7zCOZbqNbMt0iXVQWyV2f2s5I5GJCeLjMHx
	Nkom0rp9PNPndcDBAT/+5YEc9gbuLxmDZPJBGIzNtWAcJmsGY9rYU2jYh1oIVgr6sVA+Piey1BQ
	KyhYj7Kzp9gvJH2kENGgQwU5y/3U4qfN4E9AjV/vcUH14bAJ+/yISU19XByE=
X-Received: by 2002:a05:6402:210e:b0:6bc:c231:f8e3 with SMTP id
 4fb4d7f45d1cf-6bcde165038mr1267a12.24.1796418606590; Fri, 04 Dec 2026
 13:10:06 -0800 (PST)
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
 <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
In-Reply-To: <CAHS8izPw=qOtHNvWQAA=2KwmaB97y4VmKhcMmyrr_3-hCA9=4A@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:09:54 -0800
X-Gm-Features: Aa3M54rgyEfJWDdhbOHKKLAbQ_BWk4zSEeLMZidH9I9uiYer-sA-6fmW9D7lAik
Message-ID: <CAGWr4cQEwWaskvQ2CPut2ySwJAeu5DrearaTR1UKdZN1qAruiQ@mail.gmail.com>
Subject: Re: [PATCH net 03/10] inet: frag: reject fragments with mixed
 readability in reassembly
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:38=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > A reassembled skb keeps the head fragment's unreadable bit while chaini=
ng
> > subsequent fragments onto frag_list. Upper-layer socket receive paths
> > dispatch based on skb_frags_readable() of the head skb (for example,
> > tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
> > tcp_recvmsg_dmabuf()), and require uniform readability across all
> > frag_list entries. Mixing readable and unreadable fragments in the same
> > reassembly queue (for example, when fragments split across a devmem que=
ue
> > and a normal queue, or when a size-threshold spill places only larger
> > fragments in unreadable netmem) produces a mixed-readability reassemble=
d
> > skb that fails on delivery with -EFAULT or -ENODEV.
> >
> > Reject a fragment in inet_frag_queue_insert() when its readability
> > differs from the fragments already in the queue, mirroring
> > IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
> > fragments to reassemble. Also propagate head->unreadable to the wrapper
> > skb allocated by inet_frag_reasm_prepare() when the first fragment
> > already carries a frag_list.
> >
> > This issue was found by code inspection while developing per-socket
> > devmem RX and reproduced and verified with the accompanying net_test
> > KUnit tests.
> >
> > Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> > Assisted-by: LLM
> > Signed-off-by: Octavian Purdila <tavip@google.com>
> > ---
> >  include/net/inet_frag.h  |  1 +
> >  net/ipv4/inet_fragment.c | 13 ++++++++++---
> >  2 files changed, 11 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
> > index c1fb419a9cf03..668cb042b36b3 100644
> > --- a/include/net/inet_frag.h
> > +++ b/include/net/inet_frag.h
> > @@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
> >  #define IPFRAG_OVERLAP 2
> >  #define IPFRAG_MIXED_SECPATH   3
> >  #define IPFRAG_TOOBIG  4
> > +#define IPFRAG_MIXED_READABILITY       5
> >
> >  /* Max sum of the truesize of fragments in a queue. This keeps the sum=
s
> >   * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
> > diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> > index f330d0a398233..caf07cf1a411c 100644
> > --- a/net/ipv4/inet_fragment.c
> > +++ b/net/ipv4/inet_fragment.c
> > @@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue =
*q, struct sk_buff *skb,
> >  {
> >         struct sk_buff *last =3D q->fragments_tail;
> >
> > -       /* The reassembled skb keeps the first fragment's secpath. */
> > -       if (last && !secpath_equal(last, skb))
> > -               return IPFRAG_MIXED_SECPATH;
> > +       /* The reassembled skb keeps the first fragment's secpath and
> > +        * readability state.
> > +        */
> > +       if (last) {
> > +               if (!secpath_equal(last, skb))
> > +                       return IPFRAG_MIXED_SECPATH;
> > +               if (skb_frags_readable(last) !=3D skb_frags_readable(sk=
b))
> > +                       return IPFRAG_MIXED_READABILITY;
> > +       }
> >
>
> I think this regresses io_uring zcrx for fragmented TCP datagrams?
> Unlike tcp_recvmsg_locked() / tcp_recvmsg_dmabuf(), io_zcrx_recv_skb()
> -> io_zcrx_recv_frag() actually handles readability per-frag (it falls
> back to io_zcrx_copy_frag() when !skb_frag_is_net_iov(frag)) and walks
> frag_list recursively. I don't think we want to regress that.
>

I hadn't considered io_zcrx_recv_frag() handling per-frag readability
across frag_list, thanks for pointing this out.

The underlying issue on a readable head + unreadable frag_list entry
is that head->unreadable stays 0, so __pskb_pull_tail() skips its
!skb_frags_readable(skb) check and hits BUG_ON(skb_copy_bits()).

If we instead propagate head->unreadable |=3D skb->unreadable in
inet_frag_reasm_finish() and clone->unreadable =3D head->unreadable in
inet_frag_reasm_prepare() plus guarding
skb_frag_is_net_iov(&shinfo->frags[0]) in
validate_xmit_unreadable_skb(), io_zcrx_recv_skb() continues to handle
mixed frag_list datagrams per-frag while preventing the BUG_ON().

What do you think?



> --
> Thanks,
> Mina
