Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201336;
	b=1EXDZBYsrMtbpUQR7M5uqPCn3gVaeK3+IsmAfG/T9nixAoC4pzn5E5mbD/6fVdN64NDU
	 sTrRmtWIGWrBzaILw7CtanUe28epbn4ASTgHTaMtcK4ZRZfoCcYs6Llm7Zqd4uRilc9z6
	 CsgHtw/ntGC9FlrLnay1uDJXQT1Xty6HsO2P3HZPZwPHzv6WCBxEdDUjSWG/oQw0qxNrV
	 9RbP7+l7LGInEFCYuqBAc744CbjFMMsmIJTacP2DZOkclpRRq4yIhv2mW0Va3bEpl+0I9
	 tCY1iknuvSJajRGnMBz8SVhqmxW4dNddDIG0xALCsxJMdALdx7lEl8VFtNgf2uq3E/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FOENt9zsDn6fajiFaJ9hRrS2GDEWFZbL7UQHTTwnpPk=;
	b=Me9y+/6GHVhAHVIk9lW+XhN4X6kafsXRCUtkUf10FCw8Js9kWZ1np7zNCvuhnjmeIhHT
	 qMao3jLhbVtpIIgCEyJ9SYr7ztiV4dIOg4Nf6ho8KH3WEtNVt4+KPt/tSyoxACtjH3wCM
	 1U6Nwq2+caquJNJKSC1lCmEAoAi2Rjljvc7qz6b7vxMhUNHZ+dL3wlpTd3H8tMLbf/yLJ
	 BcyNjsQhgMfbPCMPEdGIHe+4Xr8yy0dQAuZ23Kz2PFjxQSOR1BAZ8F4Z6oCogUYHS9Pgh
	 W3pshEXPDFI64a36rq4D3gXPi0uet139/nauyaH5MxC1VUEYJdMnmM8JETn70gWQPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAa86cXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1E7E6606A32C;
	Wed,  2 Dec 2026 08:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAa86cXU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7671B1F00897;
	Wed,  2 Dec 2026 08:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201335;
	bh=FOENt9zsDn6fajiFaJ9hRrS2GDEWFZbL7UQHTTwnpPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NAa86cXUYpnFlDjLGfB8X8CMJ5yySUv5CL1AsXA5NcOmd9MwQMLmjmVe/EJ605UR1
	 8W6gASjI0GOGNzNEil6wq+wvF3xX9rqBaA8Jkeg0XfA11JW3EI+03ihRm5hAPPKeaU
	 BVdoNy4f/nJrE5mV3A5gZFxtIsGyEqqHx1WwgWWU7skyOnKOM4OcwsrhMt1ZmYvfU6
	 pRjq4x0CfAYGgiabSLEvkoZO6KmNJJ0rvOAvawOly2o5ixoIJTO8jXFi/wKsFw+qNV
	 pir8poHR9xK8UCpfpjc52NMbF+VcaChtpz2o/qyYmCNSuBZYr84h7rzGKAcysFoZsL
	 YhnPnnegZgKbg==
Date: Wed, 2 Dec 2026 09:48:51 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Bamvor Jian Zhang <bamv2005@gmail.com>, Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] gpio: virtuser: add a selftest
Message-ID: <6ze2bt7j7k2buqo3ayht4v43ljtfpfyu3e2cuobmovyj4ncdqc@scuzs3cd5r7t>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>

On Tue, Dec 01, 2026 at 10:27:01PM +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> Testing, in a QEMU/KVM arm64 guest (KASAN, configfs-next 2e0fad9d2eae,
> gpio-sim and gpio-virtuser built in, busybox userspace):
> - with both fixes: PASS in five runs, no kernel warnings
> - without the dev_name fix: FAIL at 1.1, as expected
> - with only the dev_name fix: PASS, plus two KASAN reports from 2.3
> 
> The series is against gpio/for-next.
> 

Thanks,

This looks good to me but I'll wait with applying it until the two fixes
you sent are upstream in order to not carry buggy code in gpio/for-next.

Bart
