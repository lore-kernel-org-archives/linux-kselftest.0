Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592260;
	b=TyV/UTGzx0RnXCiTr77VC4NW81wGjqK5GmFWKCHZojHptCLIn5AYIDP6Fo+DPkF9Lnlj
	 ChHhHjdIkmeRwVEE5EzK7S1DPUKkLq/TeipH/tqGaD2Yl/6/VwfOVbcCAa8mj2A9mdvrc
	 KresmrwL47saCAyuzk6YZzFruN6U2Zi4cq3NjojEIJ9H4yabUqDu+VKigVnwJHXtAiRt+
	 TgShZfdTqi9wOOGOqRyRDpnWNk0Ma8XsTgBGDMib3RCicZU5faMtWK8ISwWRAFEHkwzSQ
	 XhlSPZnEF75gtZ6fMUN3SzupDYtMVi3DYPndYMN6/XseT5cVRlVC/4NT5jzRKcNgDgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592260;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pM9NuVjizB4mnfqWd3FSBywX3Jf+E+8RYWfKV5m/Cjk=;
	b=uxQGFJ6r3mZt+zqCv2Qu9EFRGn9+qWjKuIhOdVk2d1IYE+uun1etJorA+rpUDhs0R4eV
	 9Omg8PWDulWnG1065CIP77+RG7OMtRQpYc86zAssoKr3c9LUIoQo9nPl3fZ+MBSSH10tv
	 1hzBALYrstkBwfMC2rbwBoWfsO8dbOTvmGmzA/qHum2cxPX7XBvf8FoRnehZCwXkbnsNg
	 ZiPEpytOGgPDl1zlu9y+aRErBjVDQcuHQa72P4OHLNuOJL9R2R1mwXEz1H9VEc8VSrRNs
	 xhbwdWxQrZgEUiE0R2TlxtzxMXZX7N9j9T/UrDl1UD8zgPj1FUBqRktfx/0c5wH2/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB4GCaWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD5606A31F;
	Wed, 30 Dec 2026 00:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB4GCaWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D65D1F000D9;
	Wed, 30 Dec 2026 00:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592259;
	bh=pM9NuVjizB4mnfqWd3FSBywX3Jf+E+8RYWfKV5m/Cjk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KB4GCaWpSrxoPGORtAtE8igdWk7JB4eU8T3JJWtr90517ACPJVhFLihLu29P1hn8l
	 fXfSVzfXkFfblkumzdNnlBqmYQoeH6iStKGNIRluCQMC03O/YtTjiTEluVO19pxbAN
	 PgmXJA60oLx8Wr2KBMPdgb4u33xDPNMT9u6lR1OaUKmR7uSKg5mp1OGGyMkP5Dc7g3
	 +dcAaFv4ONrzQUmnBCDfdOyiUDm56vxMWfeIHX2HYPYim2pofEADZsJpmQjOX1+Wr5
	 kyPf3M8EAxF+MpeO11PHROQe6qx2878A3oHXUZsq2bSpf0qmTPH1gcm1FHGFhjiHrY
	 aEuqQJrhHZLyQ==
Date: Tue, 29 Dec 2026 16:57:38 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Victor Nogueira <victor@mojatatu.com>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Willem
 de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, sashiko-bot
 <sashiko-bot@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v5 0/6] net/sched: bound the deficit-refill
 dequeue loops
Message-ID: <20261229165738.2ae09ed4@kernel.org>
In-Reply-To: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
References: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 09:55:10 -0300 Victor Nogueira wrote:
> DRR, sfq, fq, fq_codel and fq_pie refill the head entity one quantum at a
> time until it can send. With a size table that inflates packets to 1 MiB
> and a quantum of 256, a single dequeue over N entities can loop N * 4096
> times under the qdisc lock. This series skips the rounds in which nothing
> can send, so a stalled round costs O(N).

Doesn't apply as is, but this is probably genuinely net-next material
so let's wait until after the MW.
-- 
pw-bot: cr
