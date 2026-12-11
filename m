Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980756;
	b=ZBbGe71zQM8MPQ0fED5XfIRPs/Ps5oIGT5mGssS0Mr9PRQSdn46G/c/lcwD78jrpW4my
	 FIhqYkmzx4rI5FpwOUprPwfsiNCDANfLSKPuHmudnTWPLserhnmV1xj4xryNIbkROm2wg
	 LLdQQDXoM5vSt1RsEHbUDc+WRnekJ5UEp72cObu3P5muGCOiaBk0RT3T6uBhFonDpuHy5
	 NwqBggzUFvBxG2fxcZhPP9T5+nWcVG41fyvKgmX8hN8RTbWMx7Yvj24AO4I/d+iy41jzy
	 6iskwhhUezkoWOOM6kCr3VAsakkqzsC1GxCt1t5LahVGx2TGKfljYmwtkM/rAHMVyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
	b=1gXdOrz4o7No9hvcyyoIxRqWO2JC2nheOp29MkgvFAQ/skihUr4FY/BMWZYj6+M86HZL
	 q5DBNLyHW1exm0V+AH5J56Lu7vEa63tbpGeRRTbNq1xjlAuL8RoR09bWqqKBQdwK2p5Jq
	 +T+PfgPJeBIy9Ky89cjcKqGZBHP1wV4l19WIlRD1PbS/Th+Oj5q0jd4hlsRs0H6reb+Oo
	 Z+X4kxy0PxTHLbkKZVsIFsZoF+XlrEYWM3j3k3NR44S28pSsWSKCrBh93JIkJtplOTX9H
	 FGg1+GeiyZ2bSEniTDIZRMWWXNxb02CeBpmjRgxc4m6lhfmkDuMDuDJKnUdh7GHe/gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02B2606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso666323a12.2
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980754; x=1797585554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=HzMRGMr0PLIPLF4VAGk/VlZnUGAxcDH5PmDai1c3WEh8S9hD2n4K5dF7czpRiROnx0
         ppxwKcldw9M+tiJxYPOLuWNOq/8ktrWAIyxRXbvQJ9CAcOssvihUHR/DjdiO/NooW/S2
         kLU6EGm2UIw+Wj2+FSkZcJQO8iAsyxaaJflUFAz0SfLrxV2YlKUbX0aOwSE0tmatEuqv
         tm8dFAWCuUvcnUpbF4t1DvrrVcIWYxxu02iANZbohAoo3x2WGVu4rOP9Gagz8y54/7pE
         O0T5+0Ye6hfAsaJlJTgCqhEk0Nt4kwpeHS1DyGgRjk0lFtYOOZ0hyBpw//fgkbBk4TUp
         27QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980754; x=1797585554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=WP7hrOZmZ61gN8HoEVU9AqY9sGkKUW0HWrGNZ9T6jkmjEWtw47IPYLmOe7q7ObvsCn
         jpVObJUZ1PmHRAnysDbKhycgenXNTnku7nHx/U/S3tLC2wRC5gcXdag/OzRttJwKvgyB
         noL87/OT1+A6MdQxjJewpbau2m2FbYPAtsSJPzt8OuO/h0A+omV1D+XJdV9AshDIXkjV
         vp7u5TDi6zrRvs6q8oO3d9rohiQVUIhzslf00VAug7QRdYqyVDl3Ck1w6LReT1RdAmYW
         NmzE5nxmD4bicfJ4YdI7TOYpzB+YIYZU2xMfJ3d0YDwL8fFpj6/uSMVyDN3aAD8cWJOU
         BC7A==
X-Forwarded-Encrypted: i=1; AL+hErHrdI71m5F77XYzm2wazjtym3vn53yJnK8FutboydK/NQBqR2nP9yeO6SmVtalW15qw1CDYvmAexX/iLdgPOhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuk5dR6GKp2ugv/yy4U5RPvcVaHl6/cQyVGCQbj6iwXEeCJpfj
	6YB88GK1FQwZaWONMio1B6WDvMFIeIasGJLYciilQ+o5ZC0cUTO6Yo4T
X-Gm-Gg: AZFdTZcz8wJCFpwcENG+zxNc7Qjt5avKeo3mOGOD/HpwIitNqzw2q8eV/dlVP9674e8
	PdGBAcl4yK0rVvm6WmnYExnBSmJH1q/qVuZhrbVOVPhj8rD1/7o8FN3c98ab/f3GyB6MnxHBRyP
	A4p9cau3rIlLOw52qZQtHySx74lKM7QdAKE8MuMCMw7KHP9damGvDBSus2uXpyf4GveChE0VtM6
	UXit/ncEprGTfJz/890oKPO63X7AE61ILEnJFRJG07vrWRG1FPZPolpNlF6ZrlMQhr8k04ILHkT
	D7ty5zEKnYavhwncILzuRp0F2siioYudqfo/xh4QEzN5i5kej0YHssrr0cyZzesK1NefTNoIxM3
	Ng8I4us+AWBoPVRRyoYrWs17gUMo5GS/rH1HwEeDk970HIa/y/Ja5TDbZ5J01SjiiVhZw6Suix3
	BYCqjWrzPsSJU2fDEflaa0uL38A3wxGJmjHMVYzfu2BQFnmBRGStzbSTEWWx10qF30hKGQA6UlS
	T/btMzo6+DcDOOoQAldjiXdOJlu1YFaU02TCCatwRNg+NSPaSGtoEaMuFq5i59x9Wq3pMhbIZUv
	UoFQ+nRxxTkfVXT73Qdxk/6UW+Q9mwX+eV6s1CYogYVNVuCD
X-Received: by 2002:a05:6402:2b91:b0:6b1:c7d9:b631 with SMTP id 4fb4d7f45d1cf-6c16bf02a41mr1221123a12.23.1796980753911;
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c1609437dfsm523702a12.25.2026.12.11.01.19.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] wireguard: peer: free packets left on the receive queue on removal
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091911.20305-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179586151692.3135.13303430947283381708@kernel.org>
References: <20261127102243.49405-2-apasichnik9@gmail.com> <179586151692.3135.13303430947283381708@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Sashiko AI review wrote:
> [Severity: High]
>
> Do tx_queue entries really keep the peer alive until draining is done?

No, that claim was wrong. They keep it alive until the worker's put for
the last entry, and the worker reads peer->tx_queue once more after
that. If peer_remove_after_dead() has dropped its reference by then,
that put is the final one, and the peek that follows can run on a peer
that rcu_release() has already freed.

> wg_packet_tx_worker() predates this patch, but the new comment relies on
> this lifetime guarantee to skip tx_queue. Does something need to wait for
> transmit_packet_work before the final wg_peer_put() in
> peer_remove_after_dead()?

Yes. v4 adds a patch that calls flush_work(&peer->transmit_packet_work)
after the second flush of packet_crypt_wq. By then no encrypt worker
holds a packet of the peer, so the work cannot be queued again. It is a
separate patch because the window is there without this series too. I
have not reproduced it; the patch follows from reading the code.

The rx_queue patch no longer says anything about tx_queue.

> [Severity: Low]
>
> This isn't a bug in the code, but could the message also mention the
> other effects of the leak?

Yes, v4 mentions the key material that is never zeroed and the
handshake entry that stays in index_hashtable.

> [Severity: Low]
>
> That list does not include a wg_packet_tx_worker() that is still
> running, even though the new comment says one can be. Should these two
> comments be updated to match?

With the flush_work() in place the transmit worker is done at that
point, so the list is right again, and the comment that said otherwise
is gone.

On the selftest patch: v4 says in the comment above the loop that the
leak is only caught reliably with NR_CPUS=1. I have left the Makefile
default alone.

Thanks,
Andrii

pw-bot: cr
