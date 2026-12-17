Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535525;
	b=WYJpv/fc7jc+iUXTFpPsKEloThjmRopzNKpGq5Cw8TWU1qbD5eBsUfJPeQ/Pp8oJ9lD3
	 1GQJlaxKO7afndVPBg2nlNHweWgXS2/xu8LTJo8OB/iwnUhvAF7xJyNuDmGdB4eyzo0TQ
	 02nxBo58TuKbaHJTCEGTJzwlsyQS51P14M7t5vy3lEGNP9RG5SqX88/oEqtUoct5tbENm
	 wK7oPephJgB2cZ/yKojb80Sezj8fKjuGmQg5uIldo4CA9Gip7ruWQiK4IETa/YQVQ6+dU
	 bONIOrMjlBhULcdAWfv2X6ksDD7RTDE48/UGochVgfy1HTl7ewciF8xhXSRDjGDd6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
	b=HID40+QoPLCRv2JHmpdOn0K3J1wcZn4uymLnZj6r3L9i6U2ZPt6ZCTZneo6pDbvinCHE
	 Rtv13jIQhCjH0BBiOjLhmXp54W7uZdXmgLKDKvuihDYJg72nS29/z79VCfwO1jVBNr1oM
	 8yAIFI/pFBaKo+17hjoRGBXNAmgTBrHbygGs2KTUuls11EdYSAFQTKXx9gIYuSd86ES2J
	 ZZ8D3abma3IbOURMoAVHmJzxfecuJoOVEsEXUfdf8JjtMnky9Y7Wl91hCFN2koldMqspj
	 YGTn+uod452N9Nzv63TNE8Gkcm64aX3jRxE/KjwW7GiFHHcqnFkeFs2F6HrKCcIBuqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AB5606A68B
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AB5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f429e7f22eso6665ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535524; x=1798140324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=eJsp8cKsW26Mz7Pll3CFix65E63+GRi5aIpHtbbpyHBvATqALE2UesL3vPROZGJbgb
         8xjVgcG1qCy+Q8/U0zOLKxAInmnBARAaY052tiKI7YmswN3NInx5PY3bVQqN5J3ybTdP
         5Y86QJWPwPaqRYPbyylL8gZ6OXd441mMVKNprGg2vE+0PCARwlY4Aav73lfUC2N1Vzce
         hdsTzWsgPYEd1pEFEiA5vNwwajbdItNKQMMgKaZ9PQKPQveb5i9FjeCgJgGleDV7AFQh
         EKCwM5Sq/mTcf4QY7b89DbaJo0Pe6Z+d+ceoFf9MC2QGtbV3iG1HloaU2rEnv0tCRAzL
         dqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535524; x=1798140324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=JMSOswMfGDh+iPzMXoIOD+cAB3vZ9LRGfjnuV3hfvw8JVjZuk7EtoiPT5Tnhl1Vifc
         z+MXqrkktGswZJnqGv3OooRRE2+tYs1OcSrLSl0Law5zxJCnaqs7b97yA6Ae+PecBbYc
         3ZMO21nsmcKqmNWRPPulMLG8QEAdfRnZiotoYjsMYjI2yWmQAuZ1A2MZ5mzEmDz9ImC8
         sSE9+t1LP5R+zw0tXogsza+Qu4cgaRnchy/N1SPn/Bxt0q/PiKB3jtKq/QsvB+mnUiqo
         jN/uCMsmouN10WdBtJt1fZfvs0TScQyQMEqnHuPmoQQfGZ3WhGbtTkXOLmvPAeaXa6yy
         oAyg==
X-Forwarded-Encrypted: i=1; AL+hErGZly+ZPUGQHezUhOZQLZ6BdySVr/QwvB3vgKGrvQE1PXrGWUfqL12WdeKVqkZF7p7MLxMOwU8dBnQFLHjc7zM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSU38PH3WUZQJATJw90F+hveO0HI8iHOwW6rNbDzHSfl4z69vj
	c8RBiK+la3jYfPzECrLm6WkvneRAU6aBZvo3JeEUyciLkgNZ5J+zxuCKozQcSEk7JA==
X-Gm-Gg: AZFdTZc06jLKTXXzhsy+l7B5ZJbNnDa7SXY3XNbCLMhwSwtcJkxM7a19Td+90Tlrif+
	Uevf5ZVdqPI2iqCiY4mxuYT2YfIFJhmGkMKTVVpOs3aecNKtAjaoI8BRfueJ9xo+uGqB3/h4imo
	GzW2123I/oCoHZ5Nd4jg++tGblAoI2ryhPHpNXpGCtvYkgWoxm3jqMC+RTHKPrjSRktiBNDWCgH
	7HM+OiqMpkjPcAvFWpereksD0uZeqpOf806LnuV6aIFFgJUurc/mDnQsC8RuC4fty6Xx0Dh3D4R
	KSmnY8hsEppyTZQ7s+6zkWo36d7ESahKU97+TXo6lEE+rSWYGuQ6Bk5vfkR5d6kc8x9YKNH64Tb
	RyPqA2bSU3oL/fLDx74uVRwLv6nTPoLKGWdxKz9zHb1YFPQHl+ZO0r/T47rHSWzgBXD8Odtjmpj
	qBl5nyGPTfcFSWnJR01SAqu2i5EIFVfV1xvGAT+NfRKQltbKdpUPb6ZbYo4r6Gact8TDwjTHVa8
	5I3aAeDABWz9RkkHxX3rxLCco/i/4ZSqYGeT/j4/cUXHpqR+0gvKB0C0yPqIX5cDZuVVKY6IDJ/
	k4Hhwm+PmfNaE43/bbdHIVbnr4ocA4/y+gRbvaMrbQeDAI4e/fYrRr2WuBfrHqdC353CB7k4CqQ
	9rARAIiDMTIic
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr559555ad.13.1797535523556;
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm6831275ad.22.2026.12.17.11.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Date: Thu, 17 Dec 2026 19:25:14 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Message-ID: <ayQ3GvUiv0i6tGy4@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-3-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-3-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:21PM +0000, David Matlack wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
