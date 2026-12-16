Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439691;
	b=nJEZWOTihZs4lA+DV/xLJup7MbTVoWJnolrP6M0dguOziRIgzwoiD8MnhOffM9iBDtDh
	 IYEtaVbFvBNnV6aNz5CNJ/BZo1JoGFRxE8TzH4wrMT1Jp2Jx0aGWArLaWJhD+rRdkGGSB
	 l73S+8anvc6TMGpVzVcOh3L1O+QKfnjONYcjQfmRq7o8sE8/zwwIdtpOn6PfPS4SJUplL
	 GT46v5OMYq77ObPXIqdbqcy0EUjRo+f1ihfKPcpr69MvV8wPwNQF4SwMk+2JvAhWwTJdG
	 nqKTiWdUg82BikFhdakvouumdRTTQU4b3vhS8OQQ+wVTn2ICqtRfBZRh/fEvFzFM+sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
	b=dG86AF4uI1hK1Ct4bOYb8BPyFylsVSJHk48kWY6fjOul9jQmr94JPvl1Xy5B1ZXTCWhR
	 ZlWhZIgWpzPbpSdbKD+b2jw0vpdsp+ffjuAgqeMsp1arBadGnPlSNTbMntA53vOe26N/e
	 3GbXPK8gwqEBUkXoYrrRnltcdmCKfe9dyJ41pDfVS29/qen9N1nkVmovehJ70nL+4xaSN
	 Ixe4YFOB4UK4uWBL9xKbRfVMf+D77zpD5TX0R8B4uDcH/GSqQKhYvvXQWTyhISUnmeQdH
	 npH0h+GtosSMo+GhpnYF5CMOcR0yiL161twyH9t2jIqj/eHtO1QnSoIH44NW3gfltdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D4C606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D4C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55410acdb0so314481766b.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439689; cv=none;
        d=google.com; s=arc-20260327;
        b=rcf8aSuajRunWdU30GDbl7r65HAiRO1Ekg1LN2RPb5GPsoEzq8nF1BI9sLj1Mdnm3z
         neyaWPQmDy4J8SoQHckpMcT3jLjyeMylqMKdsmOzQRKWJc0SsJb+kf6sOD+LQ03Al4+F
         vIn5JGuAnIVjoq8ZAcWkSnqsOZ3vfehj+5ocBvKVkHQnPNITM+SuCC89AJWJ6NBfWptp
         S9KxoWNwepadECRmBEg4Prq6TTL9Iyv8HjZb0BIoNk3X9KO4QpKB9Al7EF53Kb21o3Xy
         E+0Xx+XJ8PjizevYDIaVYh1ELIBCZbHL6tibFNpxvFdtF26apZMZ1sGnTdoZjpDxMjpM
         iRHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        fh=7d+3zTAIAg4XHlTF31FKE6/X6oqb4NigJHqx9bx94mk=;
        b=i4gxHaCKXYBUa5dUMC1X140jtZFmZiDmdSrbETxENHelRx3CQQhfWzc/3KYsId9qcr
         zGgYPWV7LM4Gpqw4A4FRWk7EYYsVASZ+kJ5IpThB4rQ+gLapbWr/B+stOS2tbFJK5F8W
         nzVybr9JgTNTiKkYXduyIQHRwTOOG17DbSDPmZnizSQ6APMykiHtN5RoCuk2WHKdOI2V
         S8PB5PRlUtJmZ9GzLSOgYCR4DQW0e6QmGwt0s4NNKpzaGvsAJ+M8aD7ER4OIyTeoAjeA
         zjSMdjxYeeAJHE4rfFV1U0CXWEDLTC5yeEPLz0rnIZHXHrRd7XhulPBtclkZabrhbQPv
         jcVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797439689; x=1798044489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=bY099J2UG3fWi1UWqzvTiEAVXA2QvZlXMrN/bObCwn6D0XLhIyE/v3r3drRC9o1ovD
         c2INeobBruiMVkobVelbnm2n4SDnFNQlZM4d5k88EAwQGUeUjGDngskvx/mm4sqDx0d7
         lM87rziTvIVm70PoTImlzTfmSYziyGIWUjo6ftXUU9c8wzjNNdHgf2U4N0teVHcixBka
         XKarBk/gzJ6A47jWqV4QefUMxenUYS1vxUuzBdytmASX5qmXsgivOwYnslG6q0jem6ii
         03isJqoLXJyAgCaKXu8OE65NBkwEZHRO6erZxsjTxBCQn+xKm3NGYgTfULUb/xxslonv
         HODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439689; x=1798044489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=TYq4Ch7Ai1UfnV6JJQ707hvjNWVc93kuDrAINTGZemUv6rCJXXhJtQNFlnpudV1Eg+
         /GFYkxwG3t9sdspuDQdHj6+2So16iRVijpbk0cgdeCXjf4F6EOg6OgFbBgbevydSjS0d
         Poh30YN+JN6ovRqP81nLDIutL2Eb7Le6ARYGOtfJxkydv9oydXMUxLsQoykb+7uJ7ij3
         kDRy7OST7nTnZmT8REpVvWFvPHMocbuIkMpjjsqtGpWC2nD3q+sEYdysYX+NUYAp+++c
         LVabsqMuHa4Z9wePn3FShRiB3QCzfS1v5SkTnzMVjPS0lYcAjEyCbJGZIkbnu7/5ldUB
         6C0g==
X-Forwarded-Encrypted: i=1; AL+hErEjhtCXlzg4HICwmqxOURMg8HH9Hh2DRmL8M+8wTnH07ShM6jUuG3LYt/wUQ1s8Q5CGFy0sk/+LHtIAR6GoOng=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5bra3tHzmLV8/EuozlOTfQNx3JiG+1gGXSOF5Om+zKgg+jQnY
	xZxHqHmoz8n0M837drBETkEzlw7Op7Z5tF0lF5uF9itiBEMFES7QcEhAplfLT7mwAn1h3u3/kfq
	Mv+gYere0bDhGd4OzqE3dz428USgCA16oexu8EMTPXQ==
X-Gm-Gg: AZFdTZfLGYjZM6COhwehsTxn7KUQuFJ3JoGwATyqGDgHvhyBj64aQl/s0qz7RmPZ9aT
	ppHteoQWmnP4LXLPnhgW4PnzQI8LlKNybDP5yfWi4fVnCQ32+nc0ipCq4exOYAsqz/E9vQDz4W5
	IXorFOM9ik18sm3BZmiX9otnwUju3kT036NzYCpHGACU4PmVE0ES8yMSLzqudsKEwwG1Hd63HWj
	LhyhreCE1vyA3Tyzu7YoHXD47xoOvG0ppipeIJ6vRlXcw/6vBoh/nehnV4+u7zrfAY0znNYOpfA
	zL7e6tb2zkOWOmmBFjZ53PY7c8ZNO08wKQsPrRX0ja8bDOM2J8ehFg1zHNJyfyQLq7bim1lWdPx
	M3tNJRr18o9Pv3E5fjLYvvYre0BWLzEjPgyAfeCDI27cYwJ6JdjXoqzA1/T9kxGA02snVHmJtTa
	ppWq6ZtGSlbZUxBi8f
X-Received: by 2002:a17:907:7b85:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c5675029b0dmr237664566b.27.1797439689467; Wed, 16 Dec 2026
 08:48:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com> <179743181323.3136.10687788406212516070@kernel.org>
In-Reply-To: <179743181323.3136.10687788406212516070@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Wed, 16 Dec 2026 23:47:57 +0700
X-Gm-Features: Aa3M54r_1I96tCiSjF3dDVOfHY6BRrDQVGVrPYTt46yNP89ZgJpZ3IkEhV8v0Tw
Message-ID: <CAG6=z5u4YS+yYdPZKgHA49iCtQ7sertAM7HgqBzFEcu9c9Pcew@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > -     if (toobig && xfrm6_local_dontfrag(sk)) {
> > +     if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
> >               xfrm6_local_rxpmtu(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: Medium]
> The v4 notes say that keying DONTFRAG on skb_to_full_sk(skb) alone could
> report the tunnel endpoint address to the sender. Doesn't
> xfrm6_tunnel_check_size(), on the same output path, still use that rule?
> [ ... ]
> If a segment is larger than the bundle's dst_mtu, the sender gets
> IPV6_PATHMTU with the vxlan outer daddr (the tunnel endpoint) and the
> outer xfrm MTU. Is this the same leak the patch says it closes?

This is pre-existing, and this patch does not change
xfrm6_tunnel_check_size(). A UDP_SEGMENT sender through vxlan gets the
same IPV6_PATHMTU with and without this patch. The commit message is
about the xfrm6_local_rxpmtu() call in __xfrm6_output(). The GSO case
needs a separate look.

> > -     } else if (!skb->ignore_df && toobig && sk) {
> > +     } else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
> >               xfrm_local_error(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: High]
> Can the same oops still happen through IPTFS? The subject says this
> fixes "the too big checks", but only __xfrm6_output() changes.
> [ ... ]
> The v4 notes say this was raised in two earlier reviews. Would it be
> simpler to add a NULL check for skb->sk in xfrm_local_error() itself, or
> to add the same skb_to_full_sk(skb) check in iptfs_is_too_big()?

IP-TFS has its own output path. A separate patch adds the
skb_to_full_sk(skb) check to iptfs_is_too_big():
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

A NULL check in xfrm_local_error() would stop the oops, but a forwarded
frame would be dropped without an ICMP error.

> [Severity: Medium]
> The commit message says that before the patch "a local sender could get
> the tunnel endpoint address". When sk (the tunnel socket) differs from
> the frame's owner, the frame now reaches this xfrm_local_error() branch
> instead of the rxpmtu one. Can it leak the same address here?
> [ ... ]
> The v4 notes list this case as unchanged, but the commit log reads as if
> the leak is closed. Could the log say that this patch only closes the
> rxpmtu side of it?

The sentence is in the paragraph about xfrm6_local_rxpmtu() and covers
only that call. The outer address in xfrm6_local_error() is pre-existing
and listed in the notes: a UDP sender with MSG_MORE through vxlan gets
it with and without this patch.

Br,
Rustam
