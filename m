Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564418;
	b=uz4cn4+7M3UD5ea8cXPysX33RNKEvcnjcIUYlarzhhTNIYJVvbisnUKs7HqndRKff3vW
	 0O5vwqrq3giU9JiW+WZTYNZByBSN9rdiEpZnzYJllcOF2C4oP/GMoiQdRrXtET+jNZi8H
	 C4f8wfdd9TKhiBb/NUY8g4yxoCD44V2veLh5M4rtaFnoXVcTaitWYyKbwWsXB8Yib9nmO
	 uPVvCcnsHqDjsxGKO12dARWAeTg24r9z3C2eBI8G77vlq8nAYHR4UiNl28W7HBHxop+2U
	 bXumq6B/1IGFiMVgBf0qN6SxLyKu8JMhGmvhROfJJBM3/ozTb/UAlYQS7SVERNLQbTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
	b=u5Qfdxjn2wJUHeHFuHvH8AkUMElvSpNfvvuYdQYzXetiTvXv0/tJDpTIr1ufulwd6z5o
	 LfVSXIqcykigTvj9p/FTA1bnLADvTxcRcoBopVxBk+JJ97hNuWZvomkzZ8xIW5nwQQ0Mu
	 EAPE6wAEDhj911sDXxYlL469H3ZO34lDjofAT4/rC+I0hFB2Dx6bRRrHWxr76yeqHoC2o
	 e6VBl3r79ZFOBppPeDcmkKouTevWUcrtyts9FfHkundzHe3MZtHsYn3EtHjDWLMfr6A9C
	 pJd9hLzBlKy2IVjCjsmPPlGjJA2b7XlNsv13d1Zw/8WKoAYsoFGbZsSa6PXRWKXjUqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rUrYQ8/S";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E99606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUrYQ8/S
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3754932eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564417; x=1798169217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
        b=rUrYQ8/SoTJj7E0nA8Uuc2iGdalYEfZTviPmV3gR8F6VLQgYwfx228kjvo9Nnh03jf
         xIZ4QSE9fw4dYlrhU0tDNZaLDvx/jY0NBw/IlNK7RuZXgXSI0HMIyIUwNSixAGU7gy0B
         MEIMF7hN4tOFF+ou0xThSSX2Kq34wPY9oNGnWzSbDtTX+vRoBoJidteCs/efAuf3AwgQ
         DZ+7kZFEvpGs5YbJeUvcvz6xXwBaWMYNnVGT4Sq7pTuFn+T87xEf4QneiFC3YblNj6Ky
         OOttGYqxjjhcCgUcq7gaRYRs2HhEckuWTiiWxSIJ7GpWshG+QYYbuar9UEVk3yPXcsEt
         192w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564417; x=1798169217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
        b=z47NuCdA/qLc0pZqEIYPpn04Rd7OYhHvyA3W7naWMr0GjynMCVXDo+KYpeB+8m1YI5
         vR84aKAll5lV1w7AOP/D6whNI1LzEK0sceH3QJBZw1XH+I1c5njI0QpRZ1Yl27t8tp9y
         2pF+JUJa5Khu1aSFTIE7rgqrhRPZ80uQvYqu+Ob4dYsfVVOgqtXI6NrknV1nYWO7iDWN
         GvB7l+laPCegfAh6HU4/2J8m+eJ/+Vzdh1ZCFq5GrdijJVFw4u11DULi5FcUpD6V7ur2
         gYMuaWIQYgXHlZ+X8zPXSoEGGliwAqPLUb/cqVdBu6V8EZMgA6QyZuD1ogrysy2FUx7Z
         e+2g==
X-Forwarded-Encrypted: i=1; AL+hErGqVu+1+W9JIL9Gc4Z4SUk1WUr39lwjiqitQB9YeDlxAtcN/3aKevXjN/8I/1tlfjGigoLDiRXt/1I33S/Eb6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGghFbRHsrlIxdIp6JbN2z2OE/r4f3iYAaldXMD/J1lejEmTOZC
	+9FCSLhSp8Fe2589vz7GWyn2YNj94Ra+hRSzFdSC/bXK1jAO4WLTDfNW
X-Gm-Gg: AZFdTZffWjqjLFUZS2TqeqNN9rvbEwDfzgcgG8ZZG284cTHGXRGpd6vLrGyJlUPstE/
	rOVcCmC37ZfXMmjRLGuKxqOBjpx6qZA7R1FY41VQ0cl9snnOjulkIGTtGexAxq1UOEHVYrL7bzG
	NknADGVjtMTuucGNYsw8/rifBjwH6Q7WWfi5wh1uxO9+JlmBV5YT8b2ws8QPTt6uT/q6UgEzU6G
	83w5iI12pUIxt6sKaLvyre5l/DZoYcDbF9MFrmX12rbG1mtA9OOLQz1F7qqby3NnhCPuM68/dPA
	LKwDwP9ibi0Ae//yeMhuFSMp8ZOAi85f82cPE0+UIpzx2yprdbBMeiSc0MsrWoJo+5J59c+l8jc
	b2DQzrku8huGmk0fQYNif3r2y5cotkofJuDjiD4lv6hQj8cWTfO3kthu/tWsuCpE77CCD7w/OB5
	C6Ez9yHXVqTWjgBAAKmM8xo3Ij2c0M48fyOFu9NlH7jUia8yi0RdGR/rVSsQq5+1mkj+/8T/Yt9
	avXsUaFi6wroQ8YDQuu2/+M3N2QGUgGgXFGU9rU972WSaDaMdexAY0vtEw0SzM0+2HbKwwzj1rF
	znWwpTBrEjFU2rbQDV8x42H1Ok2jJxez1tgNVcCCOz9ZXeastx9Vmot4/bJNGD49f7sIqVlTjRN
	RB3yS1wIB3louXo5YexX35FBrddggSV4j9chMY8sYWg==
X-Received: by 2002:a05:7300:8c15:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a725b3181mr5708676eec.15.1797564417106;
        Thu, 17 Dec 2026 19:26:57 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26457496eec.1.2026.12.17.19.26.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:26:56 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v7 RESEND 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Fri, 18 Dec 2026 11:26:48 +0800
Message-ID: <20261218032648.20898-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179746740112.3147.16220717317684077024@kernel.org>
References: <20261213152746.1354-2-ilskdw@gmail.com> <179746740112.3147.16220717317684077024@kernel.org>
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

> [Severity: Medium]
> This moves the netdev_info() call under vxlan->hash_lock.

Right, the message does not need the lock. v8 copies the old remote
address under the lock and prints after spin_unlock(), as before this
series.

> [Severity: Medium]
> Can a transmit that races with this move still cache a route for the
> previous remote?

Yes, the same window as answered for v2 through v7:

https://lore.kernel.org/netdev/20261127184010.74433-1-ilskdw@gmail.com/

vxlan_fdb_replace() has it too. Closing it needs a different
invalidation scheme, which I would rather propose separately for
net-next.

pw-bot: cr
