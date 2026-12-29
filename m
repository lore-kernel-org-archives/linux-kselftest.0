Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585048;
	b=f8LfM3ZrKL9Dq2wVS41CS6rH21lv0q6bTmCOtiKcCQ6FFPPT1PGt1dGe8RqoY8ASJSux
	 Zxq1WITgdpBpICCPTqS9a+6exrG0tmSk+tmRKIHl485IZf9opEH8OhQaj7zVlia3Hh502
	 GSWYpmqT3nESnObNMXpU4DgbNU4RSir33XWPeX4UKnTxHsJha4Z/JNQs8YvbLX5Cclcz8
	 w9iSJ27yvvnzT3sqLIXLrRgcVYLTob503B3vWSLKqL0ZWygc4WvdABlYrNbtVD5XYR7EP
	 ziS51/29edrhkMH/2SUsrTDNJdoIl/Sg6wKCvii845C7bHO7bXMbls6J2Fs16jOQGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w04vwBn/MqZZmlkK4ivUE9mT4Hmf0vpJNBXABHpfglQ=;
	b=S5LP6E0d/yNKIKuoJXCjAxZp5fLP3XkdM+CteVnqt4o9WRagoqJM2+qK7Odu0sQ+Wd1M
	 3kML6RFin1Mppkqo72tXH3XAd3tU2kE1fq84HiQBpd5+C9o+CVnvIodg7SHu7hmQMtYLh
	 vMXBBVASNk9k3I9XostXr9y3BZZlCaVTWyxZLq88MyK3kXZzqf28btf3tm4X617PkTW96
	 71SrSgk/IvaQJLxHAkIhMDmxVdD0j/oGyvT4URuSD1t5QfzGg3eCkgz8afNeRA4LXcNgf
	 /UFmp87KYUi77zxt8I10UEulkT7Ju2lRxSOaKLfnyAwSK30hCx4jP1K+NenlOjwYAwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5EewNhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EE7606A682;
	Tue, 29 Dec 2026 22:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5EewNhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5CD1F000E4;
	Tue, 29 Dec 2026 22:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585048;
	bh=w04vwBn/MqZZmlkK4ivUE9mT4Hmf0vpJNBXABHpfglQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J5EewNhd3kB+iOOuccGxtSqsb7jItz4gzR4eqLO0gHA+A1VREnvQCerT2oJoTonYh
	 nH4uZZWGNYsHZDXqa7itiP8WOrQ2YOFeW2cTm64d7Sj5XAuE3Tf2WcZTPY8NVn5U9U
	 79+QStxEayoV+9L/bqG0obGT9UH8VmfJ+DisY/pTRoKLT2ctSGBeps+Va/DrhkLou9
	 X+phh+6umDbOVRLTUdHM6xbRPA42e1O/rnJNPWtRNOiOelvIuJc6PCCllW7W9EcSrh
	 l05l21ZMuvaDKlwKWBz+pZ00tpPYLZBA3xo7U05G+ITZeICGNv8aHqIfunPOVg6VXo
	 RrypHuIIgTe1A==
Date: Tue, 29 Dec 2026 14:57:27 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org,
 xuanqiang.luo@linux.dev, victor@mojatatu.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v3 2/2] selftests: net: add CBS link change notifier
 test
Message-ID: <20261229145727.1f0b5f9f@kernel.org>
In-Reply-To: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
References: <cover.1798346362.git.zhiqizhangg@gmail.com>
	<3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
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

On Sun, 27 Dec 2026 12:41:16 +0800 Zhiqi Zhang wrote:
> Add a CBS regression test that creates two software CBS qdiscs below
> a prio root on a TAP device, changes the advertised link speed, and
> measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.
> 
> Compare the notified rates against the rates after reapplying the same
> CBS parameters, which refreshes the cached port rate through the normal
> change path. Check that both refreshed rates are within 20% of the
> 50 Mbit/s idleslope, so a link speed change that never took effect
> cannot make the comparison pass at the old rate. Keep an unrelated CBS
> instance on a second TAP device to verify that notifier traversal skips
> other devices without changing their cached speed.
> 
> Register the standalone binary in TEST_GEN_PROGS so kselftest runs it.
> Skip only when prerequisites are missing. Probe qdisc availability
> through rtnetlink to distinguish missing kernel support from a failed
> test command; runtime errors and timeouts fail the test.
> 
> This covers the bug fixed by the previous patch, where only the newest
> CBS instance attached to a device was refreshed on link changes.

Why is this 500 LoC of C and not (much fewer) lines of bash or python?
