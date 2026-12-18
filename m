Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609921;
	b=vr/RUdOS5JeLtN5AYxDU2Ay9wfVdGCMZdcVNXjUV1w8ehhCS3lnMrzmQgtNFTqEmcMr3
	 OdIIA8XJoes9bXzc9vCahX7VIKj46/U5vmD6ibSF1lNXIjkdwrnYA3/hl7wftQf0bo8Py
	 d2aY6n12fWLvMCGtF74dOaQTcG+a7Na1hPwMBvoKANFHq2bkSmnwmjluRia5CaSF13dMH
	 8/xfCFINAhT8QyzzKdGe/T7bzPcGT61RnQTcbNaDB2B1tk25KMLz55wsMsrvdM+XpLkMj
	 sFdW2KBT6eLYOC2seNEy4UjIO9pdx3qZrg8rMB8S3HCEAGtHcLl1j8yEIHB9AqSpFIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
	b=Q0sfG6XH1Zu2vB+XDtuhRabkLOm81jSYto/LgXejoB9hRHXLNuMAXFX25uCa9eWTCp2R
	 YW91sI4ZFh6MZkR/0lAeYhM5qKSfjXSSqmeM9/rBHzzsjlp7qRajy/+/9ddLdqv8PtTb9
	 KjcfkissmZPO5Nu76pABin/KqW3S+YdUP3BN7AyKTuOePSB/caZ0vC+X7f5cEV5Xi0p4e
	 E4NvguOaSX6kxr1xOkex9fTXLdXIDXzkHFtoEzVCQF0FR3n4FUfoCS0fyvPU76XFJucw0
	 YzE2NigTFnIbmVzv35iKd52UbttKyF9/O8+2Iw4aHAEhJDjQkcQlVRmJHE0bWvVezJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2775606A337
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 16:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2775606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwhFAn6e
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so11461cf.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609920; cv=none;
        d=google.com; s=arc-20260327;
        b=iKOrOBZ2nDbK0zjacUdsOmEz4ZXFWsRyNC9epNf4hx1/Di+Fmv4eAnCjGyJvdedTTV
         dLNHtcJw+6V4Fmmth3S8WgVUeqKOaNTjgLomkFJhI/tJXYGW3YzTJnO4V7wPU51gOtY1
         FHTT7p5Syu1z6ORocCK0vcg+Ici3+bO+UzdZVkKQVoFo3CoS5eJ939uodrDU5fANmV4v
         yi4wPjfyRwlbJ8D7A5IoDFyTwMUR9GiFpV+mmQ/erxiZmQbCJqmRppwM1KRTlKEOgQej
         T0KzuMt1wkpNtTzXuGORB/JmcBuWN8sKmxFX12xv4n3R4YGzSXEXK37RzO9Ss1rTmuES
         S1kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        fh=ZUWDGwa/U4K+KlJc1ZufYShGhjNZe3lPOyuJUxbxopw=;
        b=pP74S3+DbjSx7T/9H4kjP0BlSd4vQFemtGDosxtSM0jnwWpV+W3Nd9OHXYRvoOMxFh
         ohIGxqbUXDBFeAt9YBoVyeMB3FQx5tjbY0Syvwq7Rf+JLP4tIVkiqLIAAc2QdRdeuQCf
         25KbM5F1jqjiGwU0+OOQ8MFaF2IjIqmMwtl+8gnuMhZVWUXOdEWyYfLk4+9coSk9d5uR
         9+s5MMs2EzPAI+VN/P7LdgNLz9+1LZ5QMTdaNW0/g6b/cgMI+vlX6fUPxCeFnyK5AafC
         TG2zI/S5ahxREIp0OUf3LGkUsnVPw+zQfMhzMCz5koVvLqNL23djQ45llj3QGoMYlhrA
         Y+dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609920; x=1798214720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=lwhFAn6eLYnJSDseYbgBqs8rlRR8AK4HJHrpuUt0vSagyz8kliSzWxaoSzUVJXurjh
         ZDfYT0n93xPn/u8/OAxmxSc8fbxsp1uz3i1ypIUFhSKEw5H+dCN/IPiIM6lRCgVVTh1+
         pa6AfXM7JoqrPQa5CkNz9/icW2uVnAHUjY5VETP0whTruKzRra96x66UzsFk5HDS74S8
         PWIBy3dOLZvZSdhJLYHdgM6dBGtaMX3ZdKbylgYCmRjq9w1SIUxxiDv65Bbt+tE2gBgk
         ASYPwcc7XyQiPeHJ3y9Jwo8YoTODC5UVg3v9MmERgrcKSeqlUOu+eX/wrSDBQr2Y7m9m
         +OCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609920; x=1798214720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPG2J60tNceRQ0AQUafXNCndMAjKsG7LX2Kg09/oDsg=;
        b=CQ/A6FYZkQBFILU7rgz6iYTpOOuK3o78SovDqiHIGunABs4tMa8twTVHOfD5ev5Qig
         DLPyEely1usLLmnGnYrkj+DEYA+l+RuGaBAAd/KZ60U3JaNl4l1R5iRGranLNClqaStM
         /pHgdWSZQCybTu6PDFb/4Jp83qHB8e9FIwTo1h18odlftyE8EECUuuFDb3TqSaDtn9gC
         d7nqYy2rhrjoxAshvmrJlGiM/Ru/fmzbE/9g8AY7yHhWLORW3JfHbTlQp2lLPrzMf7+s
         c4y03o5VWDr8enrSRix9F6dsDPl5D7r/oiMiKuaK19kEh77JoLy3mMxplDQrn5/42CIJ
         HeWQ==
X-Forwarded-Encrypted: i=1; AL+hErFrUPTUgmyh1ZxbsJHnzT3tH8uZYHAWPMA3x+22YweZDSFpmeGxNYjTOabPCm0w2b91wN+W+TF/YEWZMxLUcs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgb29QQW0W++YIfT84pxdhci41noGeBFkekms6MvIo/STrISxh
	3o2nofPt80pV0tm/sur7zyw7nWkIEtqUf/p/xwYFzDYQDH0hn1K/JDPmuMz/afXlsUI16q4LB3n
	yympUTqU6kfuex/ycuOgbcY+rkL5tojkEXtXoVVXR
X-Gm-Gg: AZFdTZfokpRIyJvXRKcLAbdmMpZMBLwwF69AUohFITN8m2LhmH5rhdnxZNKei+0RJEA
	zPdj2jeAaRE3MoZlop71dnve+4K0G8yKZDcO1CklRuC3vbCu6G0RJcDvCjAVfS2wwHMFa4ADsuj
	OyiGQdJdiDPImp3n+kvW+IrclYjep/EWzNi8l/0RnSQ84MvYty5ZIUzZoSNJx+5ZKbVjNdcw8eH
	ZDwMMvSVexMEnVTY+PSYxCK8k6XjnhAQsqx8sA4NDZfkH5h74ar6v+GfvtdGv3zeTz8UAUxghiw
	T7azSdesKRJJLZAyesFYwE/ZGzYw2LJcAfbjpaHdf1oS2yrLRue5UPKKApZJAECTPRDOR1Q1bhF
	7UcCGryEZrwWCtwmfR6Dd3S/VGdmp7lfV3aFJNB3I7jUbXs/pkQxkWEmNrU270WxhU5wB6IPMo2
	+P0CpsqPKSOKUjVuWlCbhS4eyKguwVAhhNZkR8OxHJeG5vl3hg
X-Received: by 2002:a05:622a:5814:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5605c383ee6mr9875831cf.29.1797609919065; Fri, 18 Dec 2026
 08:05:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214062028.1840087-2-xuanqiang.luo@linux.dev>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 11:05:00 -0500
X-Gm-Features: Aa3M54oNRXnPHm5tUm94ozVBXlS6YvCSaiIOz3prH2YD3gc62du55kFesKTE_U8
Message-ID: <CADVnQy=Rbttcsp+XoQ_yDYCoE6pv+E3zkvCLQ9gHyGPH3=X_+Q@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: net: packetdrill: add test for
 post-FIN segments
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:21=E2=80=AFAM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Add a packetdrill regression test covering post-FIN segment handling in
> TCP_CLOSE_WAIT, TCP_LAST_ACK, and TCP_CLOSING:
>
> - Overlapping segments with after(end_seq, tp->rcv_nxt), with or without
>   FIN, are ignored without advancing tp->rcv_nxt or SIOCINQ and without
>   sending an RST.
> - Pure retransmitted FINs (seq < tp->rcv_nxt && end_seq =3D=3D tp->rcv_nx=
t)
>   still trigger D-SACK and an immediate ACK.
> - TCP_FIN_WAIT2 with RCV_SHUTDOWN set still accepts an overlapping
>   retransmission carrying the peer's initial FIN.
>
> The test fails without the fix (the post-FIN segments advance tp->rcv_nxt
> and SIOCINQ) and passes with it via ksft_runner.sh across IPv4, IPv6,
> and IPv4-mapped IPv6.
>
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
> Changes:
> v2:
>   - Send a second overlapping post-FIN segment in TCP_LAST_ACK so an
>     unfixed kernel advances SIOCINQ past the SOCK_DONE adjustment.
>     (Sashiko)
>   - Clarify the TCP_CLOSE_WAIT comment describing the second segment.
>     (Sashiko)
>
> v1: https://lore.kernel.org/all/20261208085242.826100-2-xuanqiang.luo@lin=
ux.dev/
>
>  .../net/packetdrill/tcp_rcv_post_fin.pkt      | 159 ++++++++++++++++++
>  1 file changed, 159 insertions(+)
>  create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_post_=
fin.pkt
>
> diff --git a/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt=
 b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> new file mode 100644
> index 000000000000..1ab9cb426cef
> --- /dev/null
> +++ b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
> @@ -0,0 +1,159 @@
> +// SPDX-License-Identifier: GPL-2.0
> +//
> +// Verify that TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK ignore
> +// overlapping segments extending past tp->rcv_nxt (RFC 9293 section 3.1=
0.7.4),
> +// while pure retransmissions up to tp->rcv_nxt still trigger D-SACK and=
 an
> +// immediate ACK, and TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts an
> +// overlapping retransmission carrying the peer's initial FIN.
> +
> +`./defaults.sh`
> +
> +// ------------------------------------------------------------------
> +// Test 1: TCP_CLOSE_WAIT and TCP_LAST_ACK
> +// ------------------------------------------------------------------
> +   0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +// Peer sends 5 bytes + FIN; server enters TCP_CLOSE_WAIT with rcv_nxt =
=3D 7.
> +  +0 < F. 1:6(5) ack 1 win 32792
> +   * > . 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping 1-byte payload + FIN (seq =3D rcv_nxt - 1, end_seq =3D rc=
v_nxt + 1)
> +// must be ignored: rcv_nxt and SIOCINQ must not advance. Follow up with=
 a
> +// second segment at seq =3D=3D 7 to exercise repeated post-FIN injectio=
n on an
> +// unfixed kernel (where the first segment advances rcv_nxt to 8) and th=
e
> +// seq >=3D rcv_nxt check on a fixed kernel.
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping multi-byte payload + FIN ending at rcv_nxt + 1 must be ig=
nored.
> ++.01 < F. 2:7(5) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Overlapping post-FIN payload without FIN must also be ignored (no RST=
).
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE_WAIT, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Pure retransmitted FIN (seq < rcv_nxt, end_seq =3D=3D rcv_nxt) must s=
till
> +// trigger D-SACK and an immediate ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 1:1(0) ack 7 <nop,nop,sack 6:7>
> +  +0 ioctl(4, SIOCINQ, [5]) =3D 0
> +
> +// Drain the 5 bytes and verify clean EOF with SIOCINQ =3D=3D 0.
> +  +0 read(4, ..., 100) =3D 5
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +  +0 read(4, ..., 100) =3D 0
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> +// Transition to TCP_LAST_ACK and repeat post-FIN checks. After EOF
> +// (copied_seq =3D=3D rcv_nxt =3D=3D 7) with SOCK_DONE set, tcp_inq() su=
btracts 1
> +// when answ > 0, so a single 1-byte advance is masked; send two segment=
s so
> +// an unfixed kernel advances rcv_nxt to 9 and SIOCINQ becomes non-zero.
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 7
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> ++.01 < F. 6:7(1) ack 1 win 32792
> ++.01 < F. 7:8(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 6:8(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_LAST_ACK, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_LAST_ACK still gets D-SACK and ACK.
> ++.01 < F. 6:6(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 7 <nop,nop,sack 6:7>
> +
> +// Final ACK completes TCP_LAST_ACK -> TCP_CLOSE.
> ++.01 < . 7:7(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 2: TCP_CLOSING (simultaneous close)
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 shutdown(4, SHUT_WR) =3D 0
> +  +0 > F. 1:1(0) ack 1
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> +// Simultaneous FIN from peer transitions server to TCP_CLOSING (rcv_nxt=
 =3D 2).
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Overlapping post-FIN segments in TCP_CLOSING must be ignored.
> ++.01 < F. 1:2(1) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +  +0 ioctl(4, SIOCINQ, [0]) =3D 0
> +
> ++.01 < P. 1:3(2) ack 1 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSING, tcpi_state }%
> +
> +// Pure retransmitted FIN in TCP_CLOSING still gets D-SACK and ACK.
> ++.01 < F. 1:1(0) ack 1 win 32792
> +  +0 > . 2:2(0) ack 2 <nop,nop,sack 1:2>
> +
> +// Final ACK transitions TCP_CLOSING -> TCP_TIME_WAIT (socket closes).
> ++.01 < . 2:2(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> +
> +// ------------------------------------------------------------------
> +// Test 3: TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts overlapping
> +// retransmission carrying the peer's initial FIN.
> +// ------------------------------------------------------------------
> +  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) =3D 3
> +  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) =3D 0
> +  +0 bind(3, ..., ...) =3D 0
> +  +0 listen(3, 1) =3D 0
> +
> +  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
> +  +0 > S. 0:0(0) ack 1 <...>
> ++.01 < . 1:1(0) ack 1 win 32792
> +  +0 accept(3, ..., ...) =3D 4
> +
> +  +0 < P. 1:11(10) ack 1 win 32792
> +   * > . 1:1(0) ack 11
> +  +0 read(4, ..., 100) =3D 10
> +
> +  +0 shutdown(4, SHUT_RDWR) =3D 0
> +  +0 > F. 1:1(0) ack 11
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT1, tcpi_state }%
> +
> ++.01 < . 11:11(0) ack 2 win 32792
> +  +0 %{ assert tcpi_state =3D=3D TCP_FIN_WAIT2, tcpi_state }%
> +
> +// Retransmitted last byte + initial FIN (end_seq - fin =3D=3D rcv_nxt) =
must be
> +// accepted without RST and move to TIME_WAIT.
> ++.01 < F. 10:11(1) ack 2 win 32792
> +  +0 > . 2:2(0) ack 12 <nop,nop,sack 10:11>
> +  +0 %{ assert tcpi_state =3D=3D TCP_CLOSE, tcpi_state }%
> +  +0 close(4) =3D 0
> +  +0 close(3) =3D 0
> --
> 2.43.0

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
