Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961760;
	b=SfeGh94G4xAQ4whwv0k3nlrSVJIJ74ir+T84IItSZUDvToshRbF8edBGs97ZhAJZztyU
	 S+OIgPVoF/XMqmb5/FKsZel3IbFfeyZdjhGiGAfpNsfYVPh5F8J0GE7G6NMP2oiLz9PIv
	 apRPcOo7FQCVyE4VmVfKzHjGIruhvdbgRzdIOE4T1TEa3KgVa8qK1DTZdk3Mg9KzJn0ji
	 RDNVzcA/BOSRZdTxCAfvDUrTuWK2OPFj2r4YdcaygNdA+v2yKLDhPZWTG6+964CXLQ4jB
	 qLAc1OLpEfpv7GMthXyqdTvCR0DqHAPDpCfWPNGVhcOxUCIXLniYLH5eKAknknP8N+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961760;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=/6A2IVC2zeS2LBX9V++RJD5ME8DNXEEuTh68dVJoVuQ=;
	b=VpGCK0LX3s34/NlFzLtGI7vHR7cER0/l8MVeqxa5Fv847JX3V3+0I+tLDimDmXf2ZRdL
	 bPl+mmnXMLdJ6TdqUjTE1hsgp9ScbWgnhWN3u6ZDnVW++DJDPdln0Pj9/hZm6WEfgf1dX
	 C6GywT7xIkyex/8MOiKJNC7Fjvbe0zrHi3ev4xOFoWVgIugVxVAcGJo8WyTFopVYxcNXV
	 QgP+O4QHgHuhPkzsxpXRNnsWE+dfcSeIminKZJSekoPYaFrAIJ+TlW6EKny8gbhVL/lND
	 AWUf70WIw2lgFNey9zJduWX/os7DWlkI7k6WT17WLUMJ6tCSO7nLRj6hZx4VJhMYjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=QB781Ygs;
	arc=none smtp.remote-ip=220.197.32.19
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CD0606A323;
	Sun, 29 Nov 2026 14:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CD0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=QB781Ygs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/6
	A2IVC2zeS2LBX9V++RJD5ME8DNXEEuTh68dVJoVuQ=; b=QB781YgsFrHvCXV3k/
	GhIKgzXNHvYo1uak3KZPxvQp9ahTvYQVicZXZvNMgSc0WsFiq5PjXEE/u7OGHgTs
	QK/erFLTJoL8AH/xScc7pJ+2QMOiFkP81At1Nlf7GBKyDosuNiT41jUkaSp5BASp
	C1BlVhEd6ipqULRSaYOdFBfwo=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgD3v3JsMwxryQojBQ--.46326S2;
	Sun, 29 Nov 2026 22:15:09 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: David Gow <david@davidgow.net>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: Re: [PATCH v3 2/2] list: add KUnit test for list_cut_before() empty list case
Date: Sun, 29 Nov 2026 22:15:00 +0800
Message-ID: <20261129141500.12155-1-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20260930130315.10195-1-zhangcoder@yeah.net>
References: <20260930130315.10195-1-zhangcoder@yeah.net>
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
X-CM-TRANSID:M88vCgD3v3JsMwxryQojBQ--.46326S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUUUUUUU
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIA3FhmsMM21cGgAA3R

> Hi David,
> 
> Patch 2 touches lib/tests/list-test.c, which you maintain. It adds a
> KUnit test case for the empty-list path in list_cut_before().
> 
> Andy has given Reviewed-by for patch 1. Could you review/ack the KUnit
> test part? I'll hold off sending the series to Andrew until I hear back
> from you.
> 
> Patch 2: https://lore.kernel.org/all/20260918081026.8050-3-zhangcoder@yeah.net/
> 
> Thanks,
> Ziran Zhang

Hi David,

Ping on this v3 patch. Sorry for the noise.

Regards,
Ziran Zhang

