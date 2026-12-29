Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567737;
	b=HbFkhl9fvMbOQmlRswwTUkqEIs7kfiBRxZ47nJcAfyGBrNZw/1JLPszWIoMXdFGD9cOl
	 Q9wol8cxK21lxE2XWBIN7KLmkkTo6FbpP0sCHNDQR2/Uwgqmj8Pfk+DlCPdfU6RaxGrVB
	 KMw4LBDFnqCoBv+My6jdNWAhABxJBrZlv5oH091KOQSg+Y2hgZPz/EHhaEDgHlFcsGRO2
	 HhXYr8xMVl6ZMFk65L/5Ej8Wu751t17GZmeJpaO0ovbW9dGM6ZDSjqF5lUjempM38kjE+
	 AMC5ESS2PTLKAmrJhDq2llYYA+KGXb+AssdchErcVnhk1cYPc+eWAhtnnxOna6BoNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567737;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OLxHjnKeNmaISPotulw3djXgrl6B3aoN/XH/PyMTaAc=;
	b=t6r8k9B7UpIgOehdZ6efwwjaCKhhjbQoOI5KRVkw6+S9HwM3bhFyhR1fAKC17uvPVaeP
	 CW5aTSxk/fhD6x5QjzLm4MoylMXeuoKyAzSdsmBubAn2XmATcquzlcssRpd8hH/8L/QJZ
	 22QRjTRoTXM+RLq/FB9XScfn5YfPno3CupXMZXC7NqQ5yRmMSCGEW/2BOgGbevDaKIAP0
	 EoHdWbBsA/15bDys6KJm2s0r5xiRGudFtaKQyq1o6PLiLgMDJOYyjfKk+kgIQ9qtVJ5u/
	 uGGm2y1c5LmsHUtuOM6/T/77DrN8PFdRlB6LoCUTO70JmGaiwo2ldEk+N3klMeIzuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ggik0ztU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24D7606A692;
	Tue, 29 Dec 2026 18:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ggik0ztU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE4C1F000D9;
	Tue, 29 Dec 2026 18:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567737;
	bh=OLxHjnKeNmaISPotulw3djXgrl6B3aoN/XH/PyMTaAc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ggik0ztUr9/ehH0MbaNW1zh8rpL9MarUYrRsEFnbVO1rQ/iohWF4ipOtgEiEkpefZ
	 dLeGNgqu3/4UkW8Bk6LvqH9GbCof/MOOn3RBkQcstnfvnK8xOqRiGt3Vrmp49Whhqv
	 Sot27COe4Ce1/X2MAmHUuDc2HUnSz3eE5dktaq2H4Z4luE76ceRWRr5D6Pc4dT7gMr
	 Z0JEg4t1frf8a/gZVh8zb0iOnYs+LGdfsDXZMgXqRfPWMGPhsR66oakRhqWOwdFHPd
	 KFQfhGV/I8WDqfEyk88dOC7WR2RyE1UlntYhPs/HQl7+hno+Jc9mxmBMgTXIUHpmPz
	 XRB402CuS3SuA==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772923.942462.15350440502453134438.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=437; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=8VVqcMeDakRVmtJU2Y2zuyFRCM6l6l/64C10MySXeII=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/cz86pBQiJAHCoxwPhppW5AUD5ztD5Zv7x/G
 yDvO5ypYK2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3lAqD/9mqyrJL92KKK2YIv/K4OIOrbbuVfQbkHWnkZLQ9rYS9R23EsW8gkWct0XSZDK6kDDGmQ2
 KxI688y1SkvyeY01zB8ROqbUkJDtQt3whoVummFXeikZsWz8LRZrvIzYabL4SuqxcujgIZZMCj9
 O6LRf+GX96cv4b7WwuXkAWoH4QW02vtGewWOGBE9cxzCByxTtsmPAM6qn1Z9lgRdXdG8O0V8esh
 RcBfjs2zO6V9YtkI05L58hVfZBUXXTodSeLP+c9ftuPXeQQENc3V2UGMcKPvUehdkN37cI8rpP/
 EBsFHf0hIVzx6Aw9Jq2GGiUpZ68uiSF3y8fcOCde8WkWwogg3QdInHcTNZXuJa8+AVu4+7hEQO0
 u8oHQOhvBJgq7SJRSmw9fjpycKMeDHtHOypgZAHkulOWzxEfJ9fmoqAEzKeg/Sqemf0mDe4lKqs
 PYbzQaN1V9vJhTwN1xLdYq3h//9XOX6JXKv7ldcuZ0UbAf4Quf1DrhZu4zp2QY+eRyZa2h+Rz1E
 79mtQm3lpb/+jYoTjGqtm1od/qd6LoWQG5Vrtlubdd0+JAIBHgwCQ3xATw8VVgcTFLIyKj/0a3V
 AAgoZLJ+r9RFaNbi8CLaEFklI26qHJbrTi0xQIISlt8gTFw7orHajtIrPJynCtjY876AcGoawXd
 iaMxz7JbzVReLTg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:32 +0000, Chris Down <chris@chrisdown.name> wrote:
> Our rollout also needs to stop if a file can't be retrieved, and we want
> to track files that userspace never asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went
> unclaimed.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

