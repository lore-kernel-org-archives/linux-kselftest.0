Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457995;
	b=T87dOme1baNTaKn/xRTAh5tywxcjVmuQ7FgVZDlYZxjDX2SIyGXjCOk6V2YgbRMCDuAQ
	 GcoRnoKinmjGpDKsxaLgrE/NQL6xrHw5aDhBP50W+rkZ/NfS7uDfmJcUJQnI0zRWkoWnU
	 RErkAO7Tc8s8NPlnoWsYjkus1fMgokQx9EB0DX7UP2O3++nA8e6zTVg3wSv6pX4KzNTxA
	 xm4wPavVkSnYJyN3eOlsfCRWbp3DVwP8XOO5E2hGqlvXRNWb7quMYfigiiTvVxkdzK+7A
	 4qcj1VIM6oHEW87GMBFQeXwQq4pfaba00vUDLD7OAFMVZZ/Aet6+5hTC88C1uY7pi0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
	b=JJaRtk2r/2h/teH8QipXqEsB61CvJKFJLS3tUyPV+Io3Oj/1x2dvJP+pZ81mxxTvexzE
	 wtGcGiNAaqs0QgOf7Ws0ZatEkf9a2OLG9FHpQ54+IXgIQn8OIlfh+V5obrr94j2WQY0wB
	 duANh9H5cfvh9XcnxBgIaMbf5d+HWsVAaYzmAspjd6m0KUY6W9CenEMGn5NnJJ/xLg0rX
	 xL0TbipJcKuC18nkhdx3L6E29WyUUkxgD+Lesod6w7LAxNj0mElqkpqED3CbAYhISziiY
	 NwAYBTH88YQ4Vu/XEVtdCCiOyWS05avOK7zHsHjxXBEYAtJeAaNDSgfp/RamtCTlFjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772D7606A33B
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=I73eAuMY
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so339080e0c.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 13:53:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457991; cv=none;
        d=google.com; s=arc-20260327;
        b=DDkv08ctGEn72he9G0K4cwVLwkslUMjc0OgOsjreufy8zIr/zvDvSaEJR8oh3rpwTA
         m5Xnv9Vikv/oIzFQqQWeOEduHwQJE+k7LkpmvQa4YDSa+pubv06oMB/e+YcL12Ga0QAn
         NK4HTSNKL6wPoXTK22urQ7UXeqST8G9T/C0AKyX9ZsTgsRn5lu+AE+JzPXzcZP4mGrM+
         ep1Gg+G4eRtD8efVdQ6aorPtDWpA41xinzoMw9i3sAhgi33+gfXlwOEu/37I+5ypNSCJ
         McQ6Vq8zHWwafFK3WlTsNJLCE6pmhT1SH57LYAIHJ2q4Ah4/eWtzL/Ho8tNxcJQfLGNG
         Zu5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        fh=u8h/FGBJQSAQh9kp+FeAd0mrkoXhlV/tJ1Xla26OzHs=;
        b=AzfgwhSlr7w4xwlqd6W9LJDkM1YsVU5X6g2R2u2W80201Vxh02EBVwvElYcmu5sYjs
         vJnUK+hRosnNMZHGilvVw6pf5jWe1Zjii5ztVSevd4TamIl3WNSKfHKQUPKxZWul7X6Q
         DlsmeXStVE3RanuGn8NMdm7iiXT4pQ9t3XuAtaHsj0iu+Tu+kPFdAOi7F+RatYfdmFmx
         WpwA1VJV5QC6dHEkV59cn+d35kmUML218/pHmr6miza7ONP3XR4syS9z6ytwGx78MWjO
         y7/v/yhuN+u7mPZAvRX+a2x2FlPIcPJrl1PDHgFb/XOzz9KmU2/T8AZVoD9OOIMonK2H
         5/fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797457991; x=1798062791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=I73eAuMY572FZFsD84rg13lS9Vr1MWTI1vlm+lwnS25rUlPYAueYfx5pU94EvXxpTN
         FK1lEyyiRihQsUu/GdeveBd/0IGnjSpXzwsj+7jio/IK/ucpL+94WnLoTZ/huF5nWgi6
         8ieDwZxgxj+3LExXfV7S4Go1Ix4FX44EfQVSvmcU9HMpABQ2QdRVEJkE8A/1ykU/ej1l
         0SgzLBiqZ640a7pgCfgyYFsanEMwzls0Rwpu10YgyLh9g7mv/uijIPHdCg8f49Y/cryX
         zemxppeBT3RmzFDMiFcsssaLWkKv0AxjDh7BvdzT8/AuvNGIlZymM6B/qYZhXcyfQbS2
         2AnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457991; x=1798062791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mjxrpsg8PMkpfAaTCcfEdecnbP1qh7zWgPo8pUxz6cc=;
        b=lEydxSjRWjv1CbJlU7qRmEJhoFgd1ZdG2xSkidVXrXrjt+AiUeZjjfhLcoRGtBfoW4
         hZTQw922pPrjarbW9kjqJPH/E7Ps0uuvEc+vDAQ6sIO7fngsdh2bGKPun7ijIBN1meXx
         h7GeO0nNyjdhGzxsi40TIzJrOLEFxsqR7ohENoi2rZRmE534eUBLZNmkr6xULpLj+pcz
         uDI2rs1AePlTHQ4CP1DVzMsm9aLFfrgYGZ6MsFO4SZrxg4lIAU8AO9Xd652HdGoDqE/r
         +JDIrC+nEPCEQ5ARfrFSPsKbm0FGnoEpo055CvuvlBsbLtnW+TWi1Xdr/3g3Ra0w1z8K
         oQLw==
X-Forwarded-Encrypted: i=1; AL+hErEnrIcRfShGZ6zRpARL/QmRX3/PUQDbNkjy3AbSO73m/CdhAyx0lUOpvlP5Rri75flIjQSDOwdR86is/Du5Jy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaJt4UPlTOo71wGTtNxmVv75g8YEQZnDgAZi2IflAAiUBJ35nA
	+nppVI7D2m39RlaDmkX0eM5uOEljoCb13wWi0ZC4has5WRQBBQfKERRGjAemQ3HdpBJoQuyteTp
	w/RDsyLoaS5jdaoV7qhVWMvRq/9NWx1ivd6jC7PoxxA==
X-Gm-Gg: AZFdTZdEl79CydPF62XCNvOKkPOurAYWQUQpK5d7pM/o4uzdpS7RZULBhN6SCNDs3VY
	SkTTXSBUXGMd3v6TBL7S4CMno2MbLkil35J3CCOENV1S1z+lXMZq6dGaC7zgOSjzW3oC+ap/0rN
	SRi/bFtVla0Sa0ft1w8CaUfTs9+f+C21KVcPncdX4hHEBUKz3bXh3S7NPPHRO6nrH2OAjHPbmfB
	o9zvgLPmhIcI13W/Ash8mZgaTygpI/KSfuqVRmktZCQro/K6XOEY7hQDsimdRF32oOzglHyXDW9
	/2UIwpyxvWZHAgbSoVUF2PpdX/BfrF6hTLFGg7S/QxkDE2siIy+hC8E4KS7L+2Dl4SIdDwkHn4W
	CASuZiUTINZyu2bJv0SPUC6GfGaWh6wKZxEbvuJUrXj8WHoM966myVrEcVqX7UanVt480dNQ27/
	0vQKYepxdnx48xc2FVi+83EsQSaKeTMNZ7YKHV9aVPFONfJW4Umtmgyf7oMs+yTJQuInRN7TbbX
	ApGt4Y1E+U/yKzfqgnVdqiZ/rbUDgBrzkkMojQNCHx/8Fji6r5TTQoa3CJxgokYvp8=
X-Received: by 2002:a05:6102:3f45:b0:7db:7ff1:e2ec with SMTP id
 ada2fe7eead31-7dd5fbd8ac5mr595615137.34.1797457991221; Wed, 16 Dec 2026
 13:53:11 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184843.1791918-4-rjethwani@purestorage.com> <179727713389.3136.7102682377466809800@kernel.org>
In-Reply-To: <179727713389.3136.7102682377466809800@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 16 Dec 2026 13:52:59 -0800
X-Gm-Features: Aa3M54q7ter9a-P7Ao5h6FEJ_Z6Q_yu80KPg44opxpI7PfsqtFa9isaveP3V_XY
Message-ID: <CAKaoeS2icTVikEutA+1dj8XMYf46Fvriw4h3hjOCwcijaAHgHg@mail.gmail.com>
Subject: Re: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt
 fallback output again
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net, 
	john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org, 
	corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im, 
	rdunlap@infradead.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:38=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] Since this patch, tls_is_skb_tx_device_offloaded() in
>   include/net/tls.h returns true only when skb_is_decrypted(skb) is set.
> - [Low] Bonding and cxgb4 used to steer all packets of an offloaded
>   socket the same way.
>
> --
>
> tls: device: don't let the NIC encrypt fallback output again
>
> This commit adds a skb_is_decrypted() check to
> tls_is_skb_tx_device_offloaded(). With it, drivers no longer apply TLS
> offload to software fallback output or to pre-offload data on an
> offloaded socket. The tls-offload documentation and the comment in
> tls_set_device_offload() are updated to match.
>
> > diff --git a/Documentation/networking/tls-offload.rst b/Documentation/n=
etworking/tls-offload.rst
> > index cf0e599c06a12..1c4becb6d3ea3 100644
> > --- a/Documentation/networking/tls-offload.rst
> > +++ b/Documentation/networking/tls-offload.rst
> > @@ -138,6 +138,10 @@ through the driver and which belong to the offload=
ed socket will be after
> >  the expected sequence number and will have kernel record information.
> >  In particular, already encrypted data may have been queued to the sock=
et
> >  before installing the connection state in the kernel.
> > +Such segments do not have ``skb->decrypted`` set, and
> > +``tls_is_skb_tx_device_offloaded()`` returns false for them, as it doe=
s for
> > +the output of the software fallback. Drivers must not apply TLS offloa=
d to
> > +them.
>
> [Severity: Low]
>
> tls_is_skb_tx_device_offloaded() now requires skb_is_decrypted(). Can the
> driver branches that were written for these non-decrypted segments still
> be reached?
>
> In mlx5, mlx5e_accel_tx_begin() calls mlx5e_ktls_handle_tx_skb() only whe=
n
> the helper returns true. The SKIP_NO_DATA case there does:
>
> drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c:mlx5e_ktls_han=
dle_tx_skb() {
>     ...
>                 case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
>                         stats->tls_skip_no_sync_data++;
>                         if (likely(!skb->decrypted))
>                                 goto out;
>                         WARN_ON_ONCE(1);
>                         goto err_out;
>     ...
> }
>
> The likely() path now looks dead. Any skb that still hits SKIP_NO_DATA
> would take the WARN_ON_ONCE() and be dropped.
>
> chcr_ktls_xmit() is reached through the same helper from the cxgb4 sge.c
> path. Its start marker branch was written to send pre-offload bytes as
> plaintext:
>
> drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_ktls_=
xmit() {
>     ...
>                 if (unlikely(tls_record_is_start_marker(record))) {
>                         atomic64_inc(&port_stats->ktls_tx_skip_no_sync_da=
ta);
>     ...
> }
>
> A decrypted skb should always start at or after the offload start
> sequence, so this branch also appears to be dead now.

Agreed, both are dead now. The start marker is a zero-length record
ending at the offload start sequence. A marked skb can't start before
it: only offloaded sends set the mark, "tcp: don't add TLS offload data
to an unmarked skb" keeps them out of unmarked skbs, and TCP split,
collapse and shift preserve or compare the mark.

So mlx5's SKIP_NO_DATA can only be reached by a marked skb that breaks
that invariant. That skb would hold plaintext, so the WARN plus drop is
the right outcome there.

I'd rather not touch mlx5 or chcr in a stable fix. I'll remove the dead
branches in a net-next follow-up, along with the start-marker bypass in
tls_sw_fallback().

> The statistics section of tls-offload.rst still describes the counter
> like this:
>
>  * ``tx_tls_skip_no_sync_data`` - number of TX packets which were part of
>    a TLS stream and arrived out-of-order, but skipped the HW offload rout=
ine
>    and went to the regular transmit flow as they were retransmissions of =
the
>    connection handshake.
>
> The mlx5 counters.rst description of tx[i]_tls_skip_no_sync_data is
> similar. These packets no longer reach the driver. Won't the counter then
> stay at 0 for exactly the case it documents?

Yes. v6 states this in the commit message, and the net-next follow-up
will update tls-offload.rst and the mlx5 counters.rst entry.

> Should the statistics documentation and these mlx5 and chcr branches be
> updated to match the new contract described in this hunk?
>
> [ ... ]
>
> > diff --git a/include/net/tls.h b/include/net/tls.h
> > index 0b001b8ab1c3b..9998b55820919 100644
> > --- a/include/net/tls.h
> > +++ b/include/net/tls.h
> > @@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(c=
onst struct sk_buff *skb)
> >
> >       return sk && sk_fullsock(sk) &&
> >              (smp_load_acquire(&sk->sk_validate_xmit_skb) =3D=3D
> > -            &tls_validate_xmit_skb);
> > +            &tls_validate_xmit_skb) &&
> > +            skb_is_decrypted(skb);
>
> [Severity: Low]
>
> Bonding and cxgb4 use this helper to pick a slave or a queue. Now that th=
e
> check is per skb instead of per socket, can one TCP connection be split
> across two links or two queue classes?
>
> In __bond_start_xmit():
>
>         if (tls_is_skb_tx_device_offloaded(skb))
>                 return bond_tls_device_xmit(bond, skb, dev);
>
> Only decrypted skbs now go to the tls_netdev that __bond_sk_get_lower_dev=
()
> chose at offload time. That choice is bond_sk_hash_l34(sk) % count over t=
he
> usable_slaves array as it was then.
>
> Other segments from the same socket fall through to bond_3ad_xor_xmit().
> That includes pure ACKs, FIN-only segments, pre-offload retransmits and
> fallback output. bond_3ad_xor_xmit() rehashes with bond_xmit_hash(skb) ov=
er
> the current usable_slaves array.
>
> In steady state both hashes pick the same slave. The array can change
> after offload while tls_netdev is still enslaved, for example when anothe=
r
> slave gains or loses carrier, or a new slave is added. Could TLS record
> data then keep leaving on tls_netdev while the ACKs and FIN leave on a
> different link?
>
> With TC-MQPRIO configured, cxgb_select_queue() does:
>
>                 if (xfrm_offload(skb) || is_ptp_enabled(skb, dev) ||
>                     skb->encapsulation ||
>                     tls_is_skb_tx_device_offloaded(skb) ||
>                     (proto !=3D IPPROTO_TCP && proto !=3D IPPROTO_UDP))
>                         txq =3D txq % pi->nqsets;
>
> Only decrypted skbs are now forced into the regular queues. Suppose
> netdev_pick_tx() returned a queue >=3D nqsets. The non-decrypted segments=
 of
> the flow would then go t4_start_xmit()->cxgb4_ethofld_xmit() into the
> rate-limited ETHOFLD queues, while the TLS data uses the normal queues.
>
> Documentation/networking/tls-offload.rst says "pure ACK packets should no=
t
> be reordered with respect to data segments". The commit message says thes=
e
> packets "take the normal TX path", but it doesn't mention that the flow
> can be split.
>
> Would it make sense to keep a socket-level check for the bond and cxgb4
> selection paths? The lower driver xmit checks, such as
> mlx5e_accel_tx_begin() and the ktls tx_handler check in cxgb4 sge.c, woul=
d
> still require skb->decrypted. The double encryption fix would therefore
> stay in place.

I looked at this, but a socket-level check in bonding breaks the case
this series fixes. tls_validate_xmit_skb() passes skbs unchanged on a
bond master and runs the software fallback on any other device.

Take a socket offloaded through bond0 and rerouted to a VLAN or macvlan
over bond1. The fallback encrypts at the upper device, and its output
keeps skb->sk. With a socket-level check, bond1 then sends it to
bond_tls_device_xmit(). tls_netdev isn't a slave of bond1, so the skb is
dropped, along with the ACKs and pre-offload retransmits. With the
per-skb check, that output follows bond1's normal transmit hash.

On the split you describe: offload over a bond requires 802.3ad or XOR
with layer3+4. __bond_sk_get_lower_dev() and the normal transmit hash
both use the layer3+4 hash over usable_slaves, so they agree until the
slave set changes. After that, unmarked segments rehash like any other
TCP flow. The packets affected are ACKs, FINs, pre-offload retransmits
and fallback ciphertext. None of them needs the device's crypto state,
and the drivers' TLS paths skip zero-payload skbs.

So the cost is reordering on another link after a slave change. TCP
tolerates that, and a socket-level check would drop those packets
instead. The "Out of order" text in tls-offload.rst is about NIC crypto
processing reordering packets, not about bond slave choice.

For cxgb4, marked skbs are still kept below nqsets, which is all
chcr_ktls_xmit() needs. With mqprio, unmarked segments of the socket
are now shaped like any other TCP flow in their class. A socket-level
check would be safe there, but I've kept one rule for every caller.

v6 adds the slave-rehash note to the commit message.

I also added the backport prerequisites to the commit message. This
patch only works together with the two earlier patches in the series.

> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210184843.1791918-1-rjethwani%40purestorage.com
