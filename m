Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243755;
	b=3435vcg5KT0IyvhMCw6GQBoeFrTPftK6JKzgciHYr8DxmyDuIdpXnQTtqGq4MV4alEUI
	 ehZPcV8oL8kJZTratbYg9bLpy9kHIUqv2U6jiHi9nQITV3jEZSicfriWAyhQuAd275wKd
	 ILwlSrQ/X5rFoFlAIcZ7LycToDNDodvjSCmSqFFCF/LpWhjbdeGQmJEKLd94HaWXbR/Sg
	 PqGzSr/qu4t++T8bPC8nXQEidpkxeHNtPsCoTQMoKr/1UVP0/18lAqc0Fc23GNZED6GUF
	 RbK12oPzO55Lz7F0v0HycFjAUbs+MEhC1ucbayw4NdtEzh1ZS3Bu7tpQffUFSjICrew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243755;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rotNm6Had45qpbe2p6TtGV4Y2UpzNp4eBIvkOS/MGYg=;
	b=ByCw1n716PMSE+kOxvpSQIK+IinJO4wI94Gr+Up6Q517w6p/fagQrq0A//FNjxXo8EQd
	 CGPJgpmzf0qj3uU048YehFyQL5rVd/VMEjTOHMYmCaihS5+xpXOELpeN2KFMrRIuTlXCA
	 IvIsl3+f7qD2YBdXdV6Auq3dKfVjLJoqhlv2rEujiyaty5GJR4tQf0R1N6BMLCeZEqGDf
	 CcApfTBLqSlvFfdoykx343gvbcwS6g45aKQohwAyr33Dlc0nk2W1TGdoZOiJvfvVuubin
	 vk5Wb/nqj0Art/n9JY9QDQ0WbdZQ4KIVm16p8a1bTZvil5KqCkMwKqkqWmcmUciESgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG3N2RgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B06606A329;
	Mon, 14 Dec 2026 10:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG3N2RgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA5F1F00936;
	Mon, 14 Dec 2026 10:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243755;
	bh=rotNm6Had45qpbe2p6TtGV4Y2UpzNp4eBIvkOS/MGYg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SG3N2RgOBcaITwckjemtwTXzS5gUt/z4Yhi+CxgyTcXTvjLceNylhIHN/LeMGejzC
	 XQOWGthguSgA2mosGEDZrGvDRp+2a2qwjZBvXvigbBKnvntD+RdyG0eqV1e60QVglo
	 epBeIMciA+Sdeag7PQMyXSevob4AoULJdYsUxxkDdljnKHD79I0anoYDgtdov2PIiG
	 ai/lZKcvGfHKi3rOAcgaS28R39vLkfo99gCMhNCqa8q9OfP5EePE0uU3Siz/zzVJ0L
	 RDTD3z9WRdH706YsR++NQGKwU+GouJirj12W3sTuVL9czACKV5TaUVstrFFdEu3HMw
	 ZYjShF9ofRoyg==
Message-ID: <2ebac2a3-df09-44b5-bf35-6820e383384a@kernel.org>
Date: Mon, 14 Dec 2026 11:22:30 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v3] selftests: net: hsr: reject duplicate ping
 replies
Content-Language: fr
To: Mariano Baragiola <mbaragiola@linux.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 hangbin.liu@linux.dev, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
References: <20261210101706.2637760-1-mbaragiola@linux.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261210101706.2637760-1-mbaragiola@linux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mariano,

+cc Sebastian

On 10/12/2026 11:17, Mariano Baragiola wrote:
> The output normalizer in do_ping_long() discards ping's duplicate
> counter. A summary with ten replies, one or more duplicates, and no
> loss can therefore pass even though the test says that it rejects
> duplicates.

For some reason, the hsr_ping.sh got unstable recently:

https://netdev.bots.linux.dev/contest.html?remote=virt-net-extra-dbg&test=hsr-ping-sh

For example, here, duplications are visible:

  # Expect to send and receive 10 packets and no duplicates.
  # Full message: 10 packets transmitted, 10 received, +1 duplicates, 0% packet loss, time 924ms.
  # FAIL: Longer ping test failed (ns2).

https://netdev-ctrl.bots.linux.dev/logs/vmksft/net-extra-dbg/results/953449/2-hsr-ping-sh/

This is only visible when using a debug kernel. Maybe in this mode, it
is more likely to have duplications? Do you mind having a look, please?

pw-bot: cr

Or is it due to Sebastian's series?

https://lore.kernel.org/20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de

Cheers,
Matt
