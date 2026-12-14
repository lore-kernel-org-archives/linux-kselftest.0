Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275189;
	b=IY8lQ90hoaeqO9xBI58wjlD0q68hicq38I67P8xaVvWQmFTukqMsQrj6hgTY9JdDs9C5
	 Fe2II0+eTEvXbxd67iF3cpkD+g1quL6R9Xyu3uBrto4Z3awpWLiVfyLf0VUVSfD0EfG0R
	 AVkep4wGpPSZtkK/rLNacAj85Ar52Cs+b+Md6cwP1O/ZX436D2sv4WXH1FcHwmgWiaZ8D
	 54AJDi2cYdjowiFsdR1w8bAym9YIaDRruLs+p5qdaRwXRrGYfHcA+6vUDM/KdQL/HW+RG
	 97WzTdxNlJchT7Ot3tweBwHpspLTlEnPe00xZLSbEr87KvKldTXZORBnQ8K3feksIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
	b=SbA2LBwiU/QQaO335tu87N0nKfOGvDXXLinffyzrxfMqnJq2i2EO6Xw+TPqOEspjMrGi
	 rfWMrAhXeaVpiR2y6YLYfeB0+3EUCEKOMAWejpmIYxQ2N3hbC3Wx6FXFbzqXcJNlUdEwj
	 hQbg0LpY4C7AdtfpfSooA9WejySiHkDAO50XVlQBbv2i3NYfv0ctAgpeHXEsRqNC9xc95
	 knPrjJC4mhUAF/on1N/QrZTK+dF+xHUrv6Ow59LYPjPR7Rsj/lxSdPqezvUlVaHbk42vn
	 iwK5CHcwcWKLdm1IIDHsyS9vWXfn+vsEi56gcXqrq2QV57FZVQaL61w5wm8sa0Mixqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAE3606A698
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAE3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade13044aso22440eaf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275188; x=1797879988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=oCBGg3RFftZizfqvHYKtOyi+6jUo0kmaIx3BrYWo67YvBHWmz6P/65jjXRu4kZl62b
         0gOoWVIk6Eaxq+KSqcumWIeEvFHRS56soEmMEdMjWfzxeupjTcjOEGVjbiBOIWT6ClXa
         nCiCsUtfsk58EcX3sR/uAEz7XZQ1w70WT+zbu4/LlALfOYoIb/4mhlCrO9ORo+zMSwiY
         jGS4HtQqduD57X52MMBvWCPP0G9JhNKddPNLlWJM7JFp2hFbRpeoQmk/i1vlLjwclxFj
         xg1KVZTO7zUu5R15ZGijr7qQFci2JYR+ne8BTA0gR/2y9Pyt1jo3gyuTGRDQxnfH1+HP
         Mr4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275188; x=1797879988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=fwNGqLUrOYxbWqRaMWywtkRAq6M7nZX9yrdKO2J2HbPGykZj6syf2jTzOQHReZgiAE
         EkWFiVIq1MGY92EDl3xfh21Aa5AiG5+F/HTtbSrk2mcjJ1sQNsrZxHeJKdeL0kFG/Eyj
         2M2sTQfPYApE/1wjfG2vY8paUzC7D4Syqs4e2Hml4WFXlLonVod4l4sQpNHKjdlVXlDx
         /FC6LAkFI3mDIqAVpb5lHxk59AdLqKa+S5QWEQgm9VISVBo6Er6TOJhnjFn6mRZbh71H
         l1SXIGpyakv0Hb6/dqInyaaUQt83FIxZOX0R8Qb1EfAyeAyFTBgVYdfu7CAPpznOcuYo
         /X1g==
X-Forwarded-Encrypted: i=1; AL+hErENzbYSu+IOC37LJS7LISrewkxIMRNIuT9zyZW6tX8gOEQwnhF451AvBuArydgOscMyiPBu6TBlRgefEuMWybw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bMBtdTi65nzNk8wa6UdQmlw2TROv5xt7sWTGxlWIMJsofmJGQ
	7c+P3IBmT0C+u7JL4NcE7pXJ4YwgyDBivkp24fCrTG3LYU1YuFNgOEvUtUz0b4Zk6JbfmYVxZof
	QZW1h4TGRpw==
X-Received: from iokk11-n2.prod.google.com ([2002:a05:6602:830b:20b0:9c4:1f4b:e117])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e70b:0:b0:71b:cf7c:6062
 with SMTP id 006d021491bc7-71c6b61545emr3637294eaf.69.1797275188017; Mon, 14
 Dec 2026 11:06:28 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:12 -0800
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-2-bab31945668e@google.com>
Subject: [PATCH 2/2] vfio: selftests: Document kernel configuration fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

Documentation/driver-api/vfio-selftests.rst describes how to pick and set
up devices and run the suite, but does not mention how to configure a
kernel with the required VFIO and IOMMU options.

Add a "Kernel Configuration" subsection under "Running Tests" documenting
tools/testing/selftests/vfio/config and the architecture-specific
fragments, along with how to merge them via scripts/kconfig/merge_config.sh
or "make kselftest-merge".

Signed-off-by: Vipin Sharma <vipinsh@google.com>
---
 Documentation/driver-api/vfio-selftests.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index 06e1e70f4416..936babeb84fa 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -24,6 +24,24 @@ Running VFIO selftests requires a device bound to the ``vfio-pci`` driver.
 There are scripts in ``tools/testing/selftests/vfio/scripts/`` to help with
 setting one up.
 
+Kernel Configuration
+--------------------
+
+The kernel configuration options required to run VFIO selftests are listed in
+``tools/testing/selftests/vfio/config`` along with architecture-specific
+fragments (``config.x86_64``, ``config.aarch64``).
+
+To merge them into an existing ``.config``, run:
+
+.. code-block:: sh
+
+    scripts/kconfig/merge_config.sh .config \
+        tools/testing/selftests/vfio/config \
+        tools/testing/selftests/vfio/config.$(uname -m)
+
+Alternatively, ``make kselftest-merge`` merges the config fragments for all
+selftest targets, including VFIO.
+
 Picking a Device
 ----------------
 

-- 
2.56.1.987.g2ec0ab4260-goog

