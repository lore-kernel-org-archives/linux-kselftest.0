Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=165.204.217.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183978;
	b=RSXyXTqAqN4IBSf5l9wP/cp+yOWSyXQchXVVRkA0uk115OnOB8srt4XywoqpmgqoT07+
	 g9wct0V5Foi9x+dFwP7WSpNXUcP+OLPibWPjjHHYDpT7zMEN9bodv8dJ+X4J9cnxpC/bS
	 kCuJOKg8Qwmf/CWNQmJnLkYF1DE6wH1mIwgn/RWiCQGI0pv8mbtmzP7ncJh/H6GMU/JoK
	 yy0RiZuCUn2XDL8etgwwqUznZrA/1uqsF0DaVlsyh7bXO9L4cAGDdScVPArBE8G4nFoAM
	 06Wva8XOK6s6GtlTSPmwa1cpMyr++UqHJtOudWo5JGvHCkopsiH6Zyj+Exne0I2RXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183978;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5/BdIy3UfunC8f3U9XGJX1nDmDONx/W5KPvAdSE4gqQ=;
	b=aQi0QTi9fXSk3hR48XBkCzHSNLQFtHzYGPSJr0YkOSh+1EaLUrTAbxU2oaoTRdRNN+kj
	 Z3ysk/CoYO1E5M0EGUhtvttNlUnTpXdRLxFK7v4XzZZYPdwsCocBlVnc56kJWpQVqAl//
	 TpUczVQvRwXuXRH973dUkCJYvJ6ktBWMcdqnrrHdoMFuooHNMGYVpEvRSQG8qGGMslopo
	 67r/P9VMKtGHzWRyzQFWRCNcoFxM4pETq9OzaScEwVmQc5q/psHE6op6eCt+hGldy5Wmc
	 Gc1XK3+W3pTI2SQMMhS8hgbjuJxXZ7klXfszq3oG8kd0p7ZcBFBIsFjW+6/bDhFGDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=amd.com;
	spf=none smtp.mailfrom=aocl-turin-03-9e62.amd.com;
	arc=none smtp.remote-ip=165.204.217.251
Received: from aocl-turin-03-9e62.amd.com (unknown [165.204.217.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4884B606A322;
	Wed,  2 Dec 2026 03:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4884B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=aocl-turin-03-9e62.amd.com
Received: by aocl-turin-03-9e62.amd.com (Postfix, from userid 1000)
	id 6B2BB172092B; Wed,  2 Dec 2026 03:59:30 +0000 (UTC)
From: "S. Biplab Raut" <Biplab.Raut@amd.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <david@davidgow.net>,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] lib/lz4: add KUnit tests for compression and decompression
Date: Wed,  2 Dec 2026 03:59:30 +0000
Message-ID: <20261202035930.3881569-1-Biplab.Raut@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120122356.2801415-1-Biplab.Raut@amd.com>
References: <20261120122356.2801415-1-Biplab.Raut@amd.com>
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

Hi Michal,

Hope you're doing well. When you have a chance, could you please share
an update on the overall status of the LZ4 vendor series, including
whether v3 is still planned and any rough estimate for posting it?

I understand that review and merge timing depend on the maintainers and
other factors. I'm happy to re-run the KUnit suite on v3 and provide
updated Tested-by trailers when it is available.

Thanks,
S. Biplab Raut
