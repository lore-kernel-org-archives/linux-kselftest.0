Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705960;
	b=wSkODreyQ1uYOeQdR455hebR2w26M7S6ujLi4LnES3acfJifH4xrHlAyD4xN4TiqEDOR
	 vQq9MCwpk8Nu6DOrE6e+KGWM3LTOZteCdAVyYgNJoB5iX3beUiM5lix9kUA1+5AEPXG1X
	 tinlN+I7rdikKeTTZYIh30b3te5Nzmkm/8XJSiQhZ1x0YfghW1MslmWmPejBtGEM2myTt
	 TUhG/ifV3U/lLCaXcACrnpudBwhL++3cjU8G4ApT4wT5bQ2K+frJY85ynuzD/4REfS74D
	 2ZN8yHtj5DS89uQLDVT+3Pz6xFZ7Jds3+ompxFVnJlYnXriL3OHli82pYfLLcegqBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6WgQq9KB3jouRNp0wpS36AgkA2Bc4RgD90TbNWnifk4=;
	b=Xn5mtT7zTr2i6eMnGLVteW+Pm14HpBvap4GlQdyRBfCgDxCEILIS1n5qjqb4GqeEmWb2
	 HFfx+OwCsh5SqAmwYG7eIagMhxriR3wZZsDTx2SdbAKX7PVud0Sjv7AyaT0DZVGfRiD+N
	 kKbwhdcGOoUllKiktw9OWtUoieFz+QZ7ZA6Th+eyCBA/ON8dv8KgC9QpfuAdHUwGoEOyh
	 fKY2or6rF58/utygCVuCB401ljg/XGA4fvk9/N9CyjfallFgPynnzj9Ulyw+GUYVhb+BU
	 UcesCQduAu/v4tdaJqfeQEjRxCpsy6g7Xcq9lkLCKifHN0PdS5bfgctXfX8beVfZaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhPcIA4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F2E606A32F;
	Sat, 19 Dec 2026 18:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhPcIA4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855CF1F000D9;
	Sat, 19 Dec 2026 18:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705959;
	bh=6WgQq9KB3jouRNp0wpS36AgkA2Bc4RgD90TbNWnifk4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mhPcIA4GFEJyFZ1DPt4JxfcporJphnnlL2h3PMZcQU//vTKEfw7EdSFmTeWd3zidR
	 ovOLGIkkbnZM4lj8JqJnjX1r7ycsHDrgHxJx3B5shi/5tOWk+lWUKSJKAJg1F1X9/v
	 qkLjmaXszVFIQgwz6UjBjUiXW1yDA/Zrhoz9BKuOtVutNA7AzLYiTo2Ugf1C1F3P0q
	 cTcNTdtc5flrLG0HMXllTJecE2UaKq8XISYiCgUJKHQHroPr3I0vUYXT7CqRE017FN
	 WPaeNaqUY4KOgFOaQltOpT+063kKrrTlR5VM23Vju1ljG4zvzr6YoVtj/nHmZmSY5p
	 +8WDj8k+TuRZw==
Date: Sat, 19 Dec 2026 10:45:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, linux-kselftest@vger.kernel.org, Shuah Khan
 <shuah@kernel.org>, Jiri Pirko <jiri@resnulli.us>, Victor Nogueira
 <victor@mojatatu.com>, Willem de Bruijn <willemb@google.com>
Subject: Re: [RFC PATCH net-next v2 0/2] netdevsim: model a transmit ring
 and its completions
Message-ID: <20261219104558.7cd59851@kernel.org>
In-Reply-To: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
References: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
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

On Thu, 17 Dec 2026 05:36:57 -0500 Jamal Hadi Salim wrote:
> I am posting this to gauge if there is interest for it,

No interest
