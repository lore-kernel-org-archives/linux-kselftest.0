Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884012;
	b=c7/gai8uwOoKcFH7IrKMf0TBK+JfzlHigT1z8XFGCTHXxRKfa0xOuimXbcd5LF1lzAd7
	 ExbVPl8E4fhPFiuilGbHcg4mNo7l8i+Yz8f8+jlful8RZLByxOVlUa9eHVUTxNru6K2pX
	 DvFhPZaWubyIhFFHWgFjUeMbcyD6LHhw3fvafOi/0hQXtSPux/GhIPuxS/qk4ACF7M7Ru
	 DZzMLVcvInKjR1LDcal76jG5jnDBLbTbEPP9BkLyAnu7HEh9l9fE0KwSKuUhgPyfwGpMu
	 2k7/bF8KBuvQo0gLvcpMbWYz75NmvVv4zigvgvKTourmmYajthYG4jDXloOO2PKDY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
	b=eij8cLhVsfmfAJ9yErqSbMzYiq6oNkdayuWIXgaZWkW9U8tfPu+bbaFNzK6WmtIW7h7B
	 60JjYnL+xa7zM/eB1O5FAXRbFqdWP7vR63crvby4AcXOoT2sm9xCt0E/GiRTmc34uWUtT
	 YsVOCIfs44SxwsAfiNfUt57Vp1R4oXZxc3QUGU8QCbBVJzdTRZV1wDTBeT55E6qbRcRy4
	 4fQgKoQb0M+GIw3sJHmkK8nq4/vRyOHUgn5KrF9unNryNp+rK9DxY7ErGzVpqANWPUf65
	 jxMDeKpYkUhhl4TqFU/Sn1n/qISOj2WSPnhvlSbIc7LMpE6mVptWX2NWxMb5Z0JRbqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46BE606A68E
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46BE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so64044945e9.2
        for <linux-kselftest@vger.kernel.org>; Sat, 02 Jan 2027 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884010; x=1799488810; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=Z2VDcYKMwSK8f67bqbtN1ZaH7xULtSLMRaWKPs30qz/vlfcL5pB+CREZxxUEph21uH
         c1GXTwtmF06l9D0kyC3AlbcCSqgJEYg8HngxOHHTE3ilr47PWNsqg/tGlmmOKD35X4s8
         iCGP/Z6DWKXojKSC0Yqwvje54TYWQdqWFym/yAqBMCaGJDLdUjgfXQ64mUxF+OSVPhad
         mfmm+fGItsXidroRkFigLSUN+IjdwLgUm19T9+iTUcHcZ6ibDe2IJPWkx0VjjXRkBs9y
         0I4h1D/t7PRqAu0YG8gkFfKro5LuWYdSAnhppkDKYLh3xAky10zN1Kod7n1nTTpuL9jM
         hK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884010; x=1799488810;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=jyZ2VfV+3VxsPcyx8lYHlEwg2gbjrfKm9UvnGbeCqterc09TZkjLw/rWH818jWoVnr
         fKjEzqOgX3Hvk1G30TQOxihBG8EDR+vj0jlBtcDSqwuqvFHY0OStjHhIIc+9IT4dwFvQ
         /d+1S3uxdoKpnR5i/dKTuCK1zAmSpO6yZyvYvhjTrYbCMj3faGg9BEjE2bE31fIZtY/y
         QQAdnOzOSZIgdiZsbn/0xJP3iFXw2NfvZIiuGr39GRC9IIqT2Xzzql1Mf85R+1KCjY2E
         SXVxvJp9PusXTLvb8BgUsuKRJ0Qm3wdg51UBG6nyDiwHKEClZx0YF4CNq9tLc0uhG8cC
         ON/Q==
X-Forwarded-Encrypted: i=1; AL+hErGM26C5cST3pMdjkyccXTOn7bGN7VqWP2AU5Dx36Ptslb5D10v98R+/aMO5dNHkUIX5GUpKHbNjn57gNudaOpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbSmmff4aQGrvN+ZCW/UgGUEdtFyrjeloQG8z6iDbUnhAltVIo
	KXZT+xxBBDKG/JIY1ZRbXN2GUkHLWaNXiEw7lQzx3LVN48KrXLSXIDrJ
X-Gm-Gg: AZFdTZdRsTX+18C6s0bUSNm9k6HUYSSqKgKKF9lbwr4z7rgFWXAhnOF2EgSuBLF8Ihx
	VG6OmjYCM3cMoR2PokbNAc74qUChMDQmutYmSfxo5WDr8Iy68gBYl0wv7vy6uYfJC9luk0RvEqf
	1IoxcNToobTzHyj/OJdsz7BTvr4X+bzLSBa3Pu9PDVydUur46qraKegFevjhRs8pMUVmnTiHwxQ
	TuDr/V7KtJkVRiJO188qI8lZafxU+6qO2fyVo8MEPlVjMEfotxnWaYX0J4orYAHLMS5KVJn/nsk
	Lw19NxE6I8Z9akOs7NuCjX4uazEWf/O8sfMR1G9N6ynObaFXg5i/wegHTuGYQOCG+K6g8bF9r+O
	+2xyR+TOCf2cbNmKNRWjQAvy++12Hdo8poxYum5OVDnm+zWcw9kz1OpHBj2MEm7XiqvAGN9qvIm
	+81ICJ7P/W0XkVv/RvnJiATmDK57UCLVvy74VflFKqNhXt/tcOyIyfkbN5C40MvJW2B6t0wr9bG
	GnOxXhzTW5bWTXSvTWPlYqDQF9TCVLKUMAvy0+B/bgal0qc7lY+0uTpy2X0pX2dGQc7eRu9Ld9F
	hTscR5wRYROh/5W8tmICY0tfxVsLnbTbOScruoHU3hUDbCtQ0BbeQVIspCw1y8LkEe+f16oTfLG
	va+hO5m127CMSHW6aC4QFg5+vY+RXDbHNm0gZ8QiDVILzgFtFfs7tYtI4Ae/FeCbI8KENA7e+2i
	xFdstxJMnUbAOfXmC9u8A/9wXYflrnQWyvXUTlM6eb3h9MH1NpEAxIdRQtLlC82H68aW7uBb8Ur
	yJ+CQEKpV0=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr597661035e9.19.1798884009690;
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm738673645e9.0.2027.01.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf-next v12 2/3] netfilter: flowtable: tear down direct xmit flows when the fdb
 entry moves
In-Reply-To: <20261219112730.2589380-3-julius@bairaktaris.de>
References:
 <20261219112730.2589380-1-julius@bairaktaris.de> <20261219112730.2589380-3-julius@bairaktaris.de>
Date: Sat, 02 Jan 2027 10:00:06 -0000
Message-ID: <179888400620.1755449.10832139705729911704@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list

On Sat, Dec 19, 2026, Julius Bairaktaris wrote:
> A direct xmit flow that reaches a bridge port keeps sending to that port
> when the host moves to another port of the bridge, and packets from the
> other side keep the flow from timing out.

I ran into this on a WE826-T2 router (MT7620) and tested the series
there, with the software flowtable and with hardware offload.

The kernel is 52ea7895c537 (mainline, 7.5 merge window), not the nf-next
base you used. On top of it are out-of-tree MT7620 Ethernet, switch and
PPE drivers, a few debug prints in nf_flow_table, Pablo's v15 3/4 and
this series. I had to merge the context of v15 3/4 in
nf_flow_queue_xmit4() and nf_flow_queue_xmit6() by hand.

Setup: lan1 and lan2 in one bridge without VLANs, the router address on
the bridge, a flowtable on lan1, lan2 and the WAN port. A station sends
and receives a routed IPv4 UDP flow, 100 packets per second each way.
It leaves lan1, appears on lan2 with the same MAC and IP address, and
goes on with the same ports for 40 seconds. lan1 keeps its link.

Packets from the WAN side that the station gets on lan2 in these 40
seconds, out of about 4000 sent, the same in both runs of each case:

                        without         with
  hardware offload      0               4000
  software flowtable    0               4000
  no flowtable          4000            4001

"without" is the same tree without v15 3/4 and without this series.

With hardware offload the PPE entry towards the station points to lan1
before the move and to lan2 four seconds after the station is back. The
entry for lan1 is gone by then.

I cannot say how fast the flow is torn down. My setup needs 2.3 to 3.2
seconds to move the station, and the traffic was already back when it
sent its first UDP packet from lan2.

kmemleak found nothing. The log has two warnings, in
mtk_flow_offload_replace() and at kernel/softirq.c:453. I saw both on
this board before I applied the series.

Not tested: IPv6, TCP and NAT during the move, VLANs, two bridges, a
port that stops forwarding (patch 1 was applied, but nothing here
exercises it), and the selftest from patch 3.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7620, software and PPE flowtable, IPv4 UDP
