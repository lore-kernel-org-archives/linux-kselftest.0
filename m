Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567743;
	b=tNBT70U0zH03hatgBQBLZqoueOpeeej5VzI6KZQdE0FOHWJGzTtrbk9ewajZHEmEl4o5
	 TY0XaYwTHoxBK7TJmwzlz6Lne5tdnPPYyaQ73q1uC5DGlNAeERjcXPeIixk+w5mTH6TYO
	 xgQn9Z5UfYaWGABzi/RTm6nCwogOtPk1UHvGu0QcaZ3KfmulqqJNr/0F+Ux9PEUxb/Rti
	 vtfiroGwyCWCVRpV4qpdHuP7NN9AXt40IealRoMe7uKCCoGuNaw1xypEbrRYAjGIJRoPE
	 IKA75k+Je94dDnAPcS4oBYaEndMjsUmzvhv04K4albar/UaKYCquHxBRsv+D8Sd7+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567743;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vFlAgcXUsckKLX6AvsIw6zTmwcon5ImKyI1bDUXejR8=;
	b=gP6i4QbLIgVl21raJyLZjK8E2fiONNPirGgDEhiJkfvrBCeGU1B5WUYUXeqSHlaMsCLB
	 29NxsNKGrOir96bL0/loLhA/u/53XLu+BsdLThMwdJ1THcM2wuY8BZ8uDjdLA6LuY1wHH
	 YdJkOMwWWSjUcHrzIob20YFdopoivRwtdBWF823O6gYOQtsVpecMbL7uGHspUXxJhiJXR
	 uRUynnM+BQWI09/qozYp1dcz5snXPaTaz+xLfEEwVL5Xcnb3ViZ50urZb5IMuPjzqKipD
	 FiRJoj4fW9tKnqDcM/4dHUM3le+1//sZqZJlcZhY0dvf5EWsZ5T9eUmBCV8UM1nU98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mMeF/jzt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E941606A6BB;
	Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMeF/jzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFF51F00AF5;
	Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567743;
	bh=vFlAgcXUsckKLX6AvsIw6zTmwcon5ImKyI1bDUXejR8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mMeF/jztUWcMT81nHvxaJUf4TF0xluYF+4BtJJiCkxzW+51TqTesgOnzKuycEc8Ue
	 cJg8bFHmqLM2IP6WqM5iu5Jgw6yV0yeBro77JOnoX9mM+BDszKQmifPpAbXqEODCgI
	 1dm8PnbLMjSjSFBS7bT2DX+voH42wysfNcCtyC3ZdlC0fION5XFSywzW+8+dWjuyax
	 hm7pC9T367a4W7CUyAn8SogEoluzw0uvXI1p4TEvGbH7ysyGo4WW0YxfvB0ye7EWzr
	 DWmQRBCMkSTHiKjm9ZSvYpiXGe/keYT3c1xKtCqmsK0vPbUQY7isGB3S05fOCBI7NG
	 nIGT5pzWv1vqg==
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
Subject: Re: [PATCH v4 6/8] kho: report how much handover memory is
 preserved and restored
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
In-Reply-To: <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b13d64e9d2c55417555c52a0a08a6ff9c390b785.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772925.942462.3119661172098957704.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=548; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=T2MjGOcTnVpQNYMbmWvUTO08gC7h8iJkh/pyWTEL4tk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c0CoWJ/VZdxpcNBV0n3QTG+jo5plsUVgSW6
 B8w3UhyLsGJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NAAKCRC7dyhM23N6
 3jlfEACdvA/avcUGZYmX3HiyJcPGLGVhoNc/gWBgfMNZOctigZoKViVAQ4913x1tncSiUIMIH8b
 r7BjHbVNzJuymPojvCyp+RyQpgxXrbEF6T0WSQmo+3mwuRCpjPc1HXnB/IXXzXuYk36rdBF1SKJ
 FD8G33vKwo2gxrnplhgd4Ij9/N68dTfKSnF4DjzY2wSUZdFstZU0Ic3qdN2Gf0WMm8wcCT0Ern2
 q4K4QLsVPweormZkYvH2d/nkrtDhgP7g37Qna9bLgfCKNiLiwikQ98XgUx3b1pa4p7Kv3GlJM20
 G4XLurryZ8sJquEI+v5hrKOTst8Rt+3hn+fe2Z49dj0LDa5XEFjOvzbWJPfnpe/aiu/QaGqvbz0
 S7OEOXml0NIAl3Dz0XyzwtwCq0hYhSq9wplw2jG43LODrXmQYiL08gvUMbWBg4addPYAAdmSSGe
 /xsMbcaUZUzpXN+juwfDNj7kOOnNe+fs7Q/epLIkTVAiUKqHvUAcku3YE6SARVP0c6HW3SmjKFc
 e4BVhSKiOb2cytVv7iRM3dph7fRDey4uIUMN4ltNJgl6FmgZx2esf/BNH/nRfvewcPlWGBBjQzm
 lIbH3cX3ZzejPasNst6/sjK1GKv+1zLjNdQZ7iIV34ozPOUW4Y5FtO6WQTzZN50+1A1QRldaEgq
 CYwlCaAD9ZcAcjw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:48 +0000, Chris Down <chris@chrisdown.name> wrote:
> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

