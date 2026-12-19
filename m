Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656313;
	b=n/Yr/axda4OdNUA1o/ko1AuHckjexhrDsPvP2DDZ/06wST6NarKnAOeIfYA3uzlKp0u2
	 yYLrQ55PMsaWvkhIa5d9IPvnxDzieG5NmVIAClZmt3PAtYkYcZ4TgxBcZZ/p2CND8D0Kd
	 clyqJ36uaYq8JQWovkU5sCbammInlLlYGgSEfLHPZpvyxQ0aPhmWmH27vFPks5uYPf2WX
	 vhb/Voc/ymOdCNs6sf2fVuYtejuuf22nPs7+JyO2px9ne4Kgrunqt9LR0MFIXkuB5l0p1
	 h/aClB+pRz0e+yAvsb14/M/MwD9vXCySkXpduVOSZKhvKa3iqfgRH0TIIt98b3PmtfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
	b=LPJzF7Jezjx03kMT9J4PyZwhcJroBfT6J8CdSNon/Wx24cO7vspoECFBjldQaFwtvxR8
	 ztN5gmxXtGHbGMzhbss6ljlF9FyobZzk28fG8toMNA3h0odb71djlD2zE8VoS4V/EQOlR
	 gZnfwW1flfh4oLu5W1Y+cnxMsJMuqElFcHKIC9bPCL121VzkybeRju9VKneEgSquVa6Vg
	 GeaiBVh/AIOwKVVZXIGCWzClEJ7Xt4oJReYb1V8T1Fx7RVrkyM3W1PZDpEQo9ffLyAJ86
	 PclYf42CWc8fLPOz3G/16/2p0ebCyqKV8dkfk59Ccm0PyUxEiCbwu3dkRrlEwKRY7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A05606A32F
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 04:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A05606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abi6QUts
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f04b691931so849266e0c.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656312; x=1798261112; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=Abi6QUtsKxDPqXz5ne8QVeNGswMaJJxYslmV7cnpiv9Piz8jzjfQUkvpq+zjHJX0OC
         E6dsWtj75/ajQ7gRngruTU8FH3SXtkE4jgq4HHao99HYb8nagPFZC1Si4ZcOavu3IloX
         o8YlcC2k8l5zwsgpELmoJpX+KakUqlke57KY/vDuxwpe8aw5p4jMaB/DRj4eiWRbiZsp
         KiZn8mSNSKrRvAS2SsxVkamQ1Ctzx069SjjXD7RSMVS+l7y1Eltf7fYIQPik9Pz59gVK
         JGC/TSTY7AvlSXVcB2PjUmd53O7YVr5MuruZ3TKVa1gDfyGc3vl8+3Hk+DvgMYNBKMxn
         85WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656312; x=1798261112;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBSie+MJJWXC1EtOV0M0xl4M/vC+78bC+m8x5dl60Iw=;
        b=A40BobDXLU7cW/U+vM3XY+wLRaqB6YTEXJbvfZovJ7yD84ZtsW3+o1hEZhSgqkqhLl
         MaZ76vIuPI1Ky3hs6d8TP1jV3uanBqw79SLXXIkLfmsyRqmyisxZOPqEY7DZrYSAqmBV
         qxoi5crR6mf11Yz+yOVatVFef9FO/qGdmbpqRpatkKSCbuZCoYEPClmcu5FasB1u2SS7
         nwLXLRT5AQjdOKvO2YrOsldFuRhMS1BfjBpOHn3ysJHbKSGbpoQFl8A+dN7TPUxd/Eak
         AE0l84nnjvYL8aXiHrjDabGY9GTUytgTYECyUF1iChhVl0vdfseCS6JpWvP+HjliF12Z
         ae6A==
X-Forwarded-Encrypted: i=1; AL+hErEHVa6cf7HQYAZjKCUqDPrCIp6QU2lJIMtyMNAZe0oIAdPw92JugGVKCJT9Zjh4Nim+ruIbWJ9FWII/QtCNHdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWuroHBCeLtmwltQNdfF6IRrU6XDxCpMpec7OQE+abCdRVWA/q
	XXGbYrqWOGNEuLrzRN5mlWGaPakpryEHh18Yj9Xd2xjC+8kNdXYG6DK6
X-Gm-Gg: AZFdTZdUiwxYeZj2kC/OCGVZ6ODvW1kWB+vDcF2b+Tqe7HCx/c1+4UgDXSBFpo4yjnk
	VNwkU3jHZRjMcZ1QwEV3E+m2Iwz4RiQXPGHxRQ1rubs451aK4eNKktMcJnlNGifZxyagYeyBbeK
	xTrzCwuFMWiOec1LitKmhJsJQfk3sOBYVPyBNOfRDNZHFvnTEwVktWhZ1RrytzcfwUJxd4WyFcw
	2N3tWBneB2MiDgm/2529eeL8B1geKFCdgcLbEP+zzT0L5NQT2bQwOxFq83Ju6QQZBKQiwOY94hL
	9ejHyNhnRgz+tsns9MwzFwqVA/tgM897MZE8usCA4fFFsCNMAUwfonIv74nw9T+DyE0s248y8nM
	m11swouJpnKecQUUn4e8iDcp9Lq9iAqZDNZmPWR+CQXyLA/i9w0n/q4XCYgKxbOelfXdTJY7jKh
	GxTCFDvf+kEnNEqYqvb+zj79SY+2wMDQArq8UIB/0bV/TAdszNa95xVHx2ThyPAkspr3rE1PWr5
	mMmU6m8SK+tgK92eXySMHgQyjXAGamfOtTdVR0uBC6Lf14DkbogUkpAqKhsphjRc3NJN98peWgY
	QGgEiRB6oMlJNMo3RAlNpMbmn5E5uKmTIqx4huEzFQG5uag4ll8xoZpzQazvW8K4PF/YCXyYmVV
	PolBpLZT+uK/Na8Ns/zY6HKrNWUrgUKfYCadZ2+ngwY4K1LvbJ1g5v1c=
X-Received: by 2002:a05:6122:614a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1d9f2b5c0mr109414e0c.18.1797656312281;
        Fri, 18 Dec 2026 20:58:32 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm170737e0c.1.2026.12.18.20.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:58:31 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:58:29 -0800
Message-Id: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
Cc: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <horms@kernel.org>, <willemb@google.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>, <shuah@kernel.org>,
 <posk@google.com>, <dsahern@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel
 GSO in bpf_lwt_push_encap()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Julius Bairaktaris" <julius@bairaktaris.de>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261218184532.1340667-1-julius@bairaktaris.de>
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>

On Fri Dec 18, 2026 at 10:45 AM PST, Julius Bairaktaris wrote:
> An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
> loses the packet in two cases:
>
> 1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
> since handle_gso_encap() matches IPPROTO_IP (0) instead.
>
> 2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
> bpf_lwt_push_ip_encap() moves the inner transport header off the
> innermost TCP header onto the middle IPv4 header, and
> qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
> when that header's source address is below 80.0.0.0.
>
> 3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
> lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
> lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
> only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.
>
> Both go back to the commit that added GSO support to
> bpf_lwt_push_encap(); as neither case has ever worked, they are sent
> for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
> of another series of mine, 2/3 while testing GSO of forwarded tunnel
> packets.
>
> I used Claude (Anthropic) to help write these patches.

Unless you tell me how you're using lwt_bpf in production
and actually hit these issues... AI slop is going to be ignored.

pw-bot: cr
