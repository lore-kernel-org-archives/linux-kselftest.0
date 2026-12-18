Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609255;
	b=O9X5WFUEcOjGH5Wp7tE5k5n6NZs0+J3vM6So373zFWoC85S9rfJOHyszeUuDM1Nv3Fwd
	 FXNxoTrIZCi3woRol/ChOObo6DLlP+HoXJ5zkSyYbERGp0tpBQnC802qBU2sQ57Kh5fCm
	 W+nQgngeCjzRS9MjZUZw38yYzAH2RdzVp8mqWQCBM/p95aHz1Kkb3HedV+58sm+DVEEfO
	 ytpPxLLmVzhvRFnfU/URmcHslg6ox7N8dTFg7/jWwt5Fi1xKCOrN3ATTQdjJbEdKYLwhj
	 vt6C70qCvClHU5rfF9JCbynuqmEYjEUWqdhR/BJMcQHPxUsvSJfUx5CKyqZeMPFhTwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
	b=5BnzCnXwqXgYi77/hnDeGrjFl+XHUwifebalRoYh065VulI0i4ibWTqrRSc1Zz+DSj8v
	 TXrVUbbD1Vl19bpKrIC9hZ11sNoMP16gm8wU2B2h/f+zlDMcJtKABu/8x2gX6k6YYYVti
	 W8SGCIZnbZUpEBEFqZ3XpVVkc4IEg6IcexPGfY4fXMRJjZsrWU7v+ltVGI2ntVndey4eU
	 yRXPDiZ7C/gHoxHpvDJ+k87l3AKvkIIA29Lke/jHnKICI/sTx9uZhnRaSULKm7TWqxWs4
	 G6CJUHW+GQRzbcUbYCB/oH5HzR81Xb5lOulGyBqeuYouRjzWVKTZ/Hkk6GIrhvsAE8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B673606A33D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 15:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B673606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55df91cf1e0so5961cf.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 07:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609253; cv=none;
        d=google.com; s=arc-20260327;
        b=MzyDWSXUJLPXoHK+eR6Tpn3P39qckPLpGZkKx4r5M+qz1DHV3WJRM9skao4mdu2Wus
         tlq+fd+yJYsq+AjqqBmXEV2txLnCeQGwYG0pyuZzYGh1C2pBXa/QmXm9Jv6B36z8OBU6
         UnxtPccVvPwrj+bFMjkh6dnYgYzBTHELT0dApYws+tfPGVrUF8tCY8zVRK6Tt9+X9z+4
         Ta3H4UxhTilw/Row5tEeeDfUIszH0iQ4rj4k3UOczftez94HjEOcuE6Rst44C2nHt85U
         ZlNbSVlET8HRugVUZycu7RzB0PtCwBhssrvRblp7ai30SqGA7KTt3u60ekp+ANEcSvaB
         k3aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        fh=VXgpSdlzxxXlu2TvQ9kuVnOfsl6W2XiUrVs3ZVjASkY=;
        b=H6zay14aB6uSJ0C+5hYaKWnP8obdMg9xHQy/xFU3HR9dc1Z4y1d2m5EJkVLZFIXF8W
         QRVTMHZgMO1pWE+9Th4Dhc8E7WRIn1g8XxxZKu/IaRVt2HsFDH3dGjSmzNOLCNhVKZEn
         PfO7Y/8OiPLLBnJ0xQvteIcyqjQtTVWrVP+KKWEIkbh97lk+6Go8x51CpSNwoStzeyYq
         RS1ftXKpbfpFW8nM/q+krv/9sOpa5Q7zjfRxkaEzTushwatyZfRTpSHfc1UhMK6y6x4w
         OjHSDzOa4T3PgWdGLiHgPhprhsw1jTZ/FyykzqN5eDYlnuHMok0VrMDg7WYAwIHRtK6c
         LeIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609253; x=1798214053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=CwDn6LqHjQJGUvAbfOQOeVqQHtwjrReuSBKFqz63xr3qJ0n/EtLd0cKcVnL+jgpKve
         Jr0NyEP1oU1+nxftQN5YSpvjohB2eDks0fH8c/NCVjACQAuzYg4WTa4Qk4CKYCII/rAg
         5mejwPkKkHJpUMFko3FRszF/R6h2k98pHJRTzcy2VF8os73mnajF0qo4Hrh0s7t9q8cN
         Hli+pJIeA6lr85tWwe4WYipJe6KySIprKW8+oLyhsd96RKJBR9jnK3Bi/lvF3KgoUt+8
         /HjQXdnCreEkBeCtlPkcJ6yFi0yu+lJNfB9yso0Ppfik3OCt1IJoecfGg3mXONtA+/TX
         deBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609253; x=1798214053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=2Un9eRBTqLTMyE9wWe2CQioUbEjZJDx0Dq0NzV9v65ivZYqaoXCSYiAsZADvKMifqd
         n8X2rRUNFAZYnnpyLn8A+SML7VpiVozZrdMCX8i+ZDUhYsylgCtsvFuQWh/GQvXZJpTQ
         9Cl0wWDH2goG7QlC4Ogq/HUF4vHNiJ9h0ue5UWJWKlCKWHDGIvKNkXfTcJNGDPfoFtvb
         hK/WqY+rVAwW+bUyrfJjULWBPeeARRyDbUt2vH2mr4r3tsY9fjh7XUclwsa3DOPyaGGW
         SolSOnIHMbtvjjrZrAgpsFq9iR4FhpvEBMtpOCbiTBGZ4+JHSTCrpmPkkAVz3nM473zR
         0rGw==
X-Forwarded-Encrypted: i=1; AL+hErFMAdMAZNSWgI9I4apmPyNVy4grhhEsIcEu5ii5Iii9V6JHz/+iKGo+Vk1yU0K8Qay+kMjsGqQ9pB3sU2tYzZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFONkrqMfnQ3heMrOjLY0gfhhzpwXFJ+239ZsgdXOJFilf4FgGP
	d7A8bO29mxeIh49jUKIwl80OVXmZZAf4lfVtHOkxkh84Z58sWOAu9L0ulYBqobi2klQ3XcDbCKv
	JbVwdEGivzcpWYeST2CRhRiksANZxafx8byWavjAn
X-Gm-Gg: AZFdTZfO08g2ACGROjUCUX6yhc0yayHRItCPKq7/MlL1PCK3AkjRw48BUkkOU7tT7rd
	Eu4CtgaYhUSUBkGQrcRKamwK7ccjCCo3Gkn11O7oia5dCMsfoefP9aVf7ZXssQqaTbGny6npYAX
	9Q53025q57mB6NyX9dd/x5UkaRzCQ0lwNllmb7vpPkETQ6awy57/UbKEPCXdws39c+xvauRz2FH
	OohHDhiK6vaaCh5fqRTkTmArez+fLdbOr+5TsQ2s/az8id10lU4sL5XXBZwIr0+35no4PLlvPk5
	3+ElMP+f7p8leXd3IT8yzMBPPGQoUAGlIEsFufZiLJ6883ilkzNwzpbwZ2tQ0oHw2wBpMdylV0N
	BB6wR8vKQjYlhLWOVRRUYrtKeV3x7/buoyF6fHdg2t0wZVPHf9of5VIiqM/zbgjCnyrQ/RbQvoH
	qvudLeRt1LQjUNRIZQM6zBSB1hTTNRs83CyYSl24N7NnMnNu2w
X-Received: by 2002:ac8:6112:0:b0:560:27eb:fc37 with SMTP id
 d75a77b69052e-5605c34f368mr8624681cf.19.1797609252769; Fri, 18 Dec 2026
 07:54:12 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <ayU0PZXA9siWI-gE@google.com>
In-Reply-To: <ayU0PZXA9siWI-gE@google.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 10:53:55 -0500
X-Gm-Features: Aa3M54od4vREltGFHSwmmQF2wUt1RsmQ5ulfnRQQ_Tzn_xw4tZxMJ-vDa8-gzKw
Message-ID: <CADVnQymt4qjpt+UN=aFLXwb1HHfhZkLDisFQcSkGU1XituxX_A@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:25=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> >
> > In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already bee=
n
> > received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> > past it.
> >
> > tcp_rcv_state_process() currently only ignores segments with
> > !before(seq, tp->rcv_nxt) in these states and falls through to the
> > TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> >
> >   after(end_seq - th->fin, tp->rcv_nxt)
> >
> > An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> > tp->rcv_nxt and carries FIN (e.g. seq =3D=3D tp->rcv_nxt - 1, 1 byte of
> > payload and FIN, so end_seq =3D=3D tp->rcv_nxt + 1) bypasses both check=
s.
> > tcp_data_queue() then treats it as a partial overlap, queues it after
> > the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> >
> > Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq(=
)
> > non-zero after EOF and causing __tcp_close() to see unread data and sen=
d
> > an RST (LINUX_MIB_TCPABORTONCLOSE).
> >
> > Per RFC 9293 section 3.10.7.4, also ignore segments with
> > after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> > (seq < tp->rcv_nxt and end_seq <=3D tp->rcv_nxt, such as retransmitted
> > FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> > after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> > tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK an=
d
> > an immediate ACK.
> >
> > Note that overlapping segments carrying new payload past tp->rcv_nxt in
> > these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> > path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> > seq >=3D tp->rcv_nxt segments.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> > Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557=
a5260
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
