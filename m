Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920826;
	b=Hi3QpHAJ41zPZK6h9PgQ4c+d4jPZsS/QHyxEE98BcsQNaSR32Uydoo/4zNQKJmZGGyPY
	 3nalXe+4qwEHdvxhvOZrF+VxixALnxqCol0a18VMWqBDD6pSxI3FG/gDPcBluQFKc/Ajm
	 xNs/gXIn0BvmH3CHBSFNIUf2y2oTghsAkcf6iT7doBZ8TIodih+QZtYcsT4eRoktNOiYx
	 zaMihsy3BLy/byPBR63O1qfLNkp1DLKXsNfxjNbWCjGwqeiqVRTeGZ3eOVnVqpUjl8NLr
	 G40rNht9mRlBks5khBn7owiB8+z4SmPkCxRQkjZM0Bpu/K0mrriZLOzpeNOR2ZFXiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
	b=VRmtiP0MfvVIJqeKQOJtZduHCt4aghaZ6cB0/oIqxuxC5u9HW2oRrJjJa5Ae3wMykmVu
	 pXU2N9+Y4SpelhL7HLQ0TCNPQjzVtnKHW5jrZ7IXRP7JRlLF/EXdVEBQd/hcLHn1rIeb0
	 eTuK1GqyJE50Yi3+2AzKd6rBQ7TMNz/I7ksvlYmdJBUrzw/zfRRSsb9MC4d3QWPIfX47s
	 FcIzToN8KvmI7GC93j81lZ+k7KEtFgBPRznTBZUudSEWs7ZW43OFN9Mt4VzcyOinCmUzn
	 WorODzRlu9oZjagv25r2O8WGiExx1jv2w6O6Ohuss+UFiLSisQK9ugS304e9wmqJPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4ibNR4k;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC1F606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4ibNR4k
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso3514595ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 22:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920826; x=1798525626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
        b=D4ibNR4k9Ut011dAhpkAhZZXDqCwV2U+3ya2uPg5nNCBmRLOoKA2xbiQVnH6excFLG
         azx3OSxDoLsIiS8aoNc7HRI6YWGMWhH3BIAoQbHvj6L1LongzoW9Svgj8BXRpj6MwPdW
         eL3iyVSJei4x78h4soWh1hEnGzc03oAMMtAYtTvifx7bM51uHHx81i5vTa49R77UXDiO
         xLWLeKoL/XgXP7D8YtawW2RKldvomUr9VgK8qX+V+alCXYMKtgQpF5e+RjPSoRo8Y8sa
         XIW2dVZJSp0WWOxrp4sSute8PeJOZK7dWmI+ZWXr/1hOkiEr8Ii62kqLQdJvuGvFlrmx
         gFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920826; x=1798525626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
        b=lDvo4H2W8oHELo7u4t1sK6sTvSOCY49fmrK4UwO1AOfhLL2Ohvq1Nb/i/rcCiwcH8H
         i7KQ4QCoRl9Buu68KN3pRC26e4gCtDtcwpc21ymUwzYE3Iw5J/stBgiOE+9lMoTqNJNU
         SN57K/2foURrA+2Ytuyrz896Mj1HQkkBF3uYK+gz1Y1OYpDBfc9g0Ceod0bO74uVLzN6
         7GkjDQe7c8M7b34RDZMqgEoKS9VfZ6LvvibpRbVArc4C828juxrGfVF154/gKojt+Si9
         /ssIIdiGzO/j8wV6SF+EJpwQQ9MlGtTbTgyZIs4CWaoqEbkzF22pVIUpNH3r8MdNxXws
         vLwA==
X-Forwarded-Encrypted: i=1; AL+hErGDjOXohga+PEQfu9heSvd30G/v0/p3r0YCoT5lkR9X11tYcak9TCDxXKvTBgLCQBpjX7aNB2KYJEysijuAeBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ8/R3WF+Blsl2kcUn+GY2rXARxGlpJPGUSnLBqOW9kLJNMPel
	6eVNBU15mL4FNfadtuul/J73pEdVv8nODZl/qp8uAHqfvY2QJuQl7ED4
X-Gm-Gg: AZFdTZcQSv3KAB/usgoiDDBgrIMFM+AzaswPsjjTscSIE4NKImzLeFDiOxNzqwUs7gp
	/vWdzT0MD8RHp7BBHcX9muQhWPggN0iPFHys47zsKnme5TMbSLA4dvXA2dvzji+UloFjyhaxMMq
	2JkAy9Pmp6YEfzrYwAJnO/RhMz4FyGMsvfDMG5PATRDPhYQeKdUQ7R8BYIt+vCEBmXS6l2arQ0W
	wd/skStGSopIEcMVQzXXg0iKwC1VdpA0PfPJ3GI+Wd/lLgr9a/itX0aSxKvGMpdwE9nq2RqlbQY
	uLy6tBJsNfQL6+yd9rW//r896Y8JAzYgMPj3/XmLRQQyMmsYzfVv+LBk9CM2STbdanLmfgzVkZI
	MCic+KfMqwhiIxNZjQLEUJl4ZcljAdcf4SotTBaxIsMk5gwtDlGU1s3WfXOrksmQk5BQhLsGoqZ
	4M/biHwoMmzQ/eVTeEsk126h0o6wUycgsTP1AfmPnRQ4O5/lvUGuRheuLTPmjiRpdISs9BCKaq4
	Rc3iqLbcsiPfZJ9QmWwFzA4DWARBHtrCCcUWsT0Bs1gzzrB6D5poZ/XC1cjsHg9pVanHEf82nnc
	QdF1RrWptV1GcoH56jVnI6y2V11PX5HCHO2DBHH5GQz4c0Gc7j76X2voktf7tAcfY5sg95lpKR+
	l7eLlw7qzRsO7awHXrFDXggAmtXkHCLnOSRbY
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f772328222mr10037645ad.36.1797920825742;
        Mon, 21 Dec 2026 22:27:05 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm7388861b3a.43.2026.12.21.22.27.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 22:27:05 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: brauner@kernel.org,
	axboe@kernel.dk,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: Re: [PATCH] eventfd: Preserve batched vectored writes
Date: Tue, 22 Dec 2026 14:26:54 +0800
Message-ID: <20261222062654.30408-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222033709.28786-1-luckilystar08@gmail.com>
References: <20261222033709.28786-1-luckilystar08@gmail.com>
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

I retested v1 on x86-64 KVM and arm64 HVF with CONFIG_IO_URING enabled.
I compared stock 64d0b2eb8742, the same tree with only the eventfd
write_iter conversion reverted, and that stock tree with v1 applied.

For two 8-byte values (2 and 3), both architectures gave the same
result. Each pair below is (bytes written or error, counter):

                          Stock        Revert       v1
  writev()                (-EINVAL, 0) (16, 5)      (16, 5)
  IORING_OP_WRITEV        (-EINVAL, 0) (16, 5)      (16, 5)
  IORING_OP_WRITEV_FIXED  (-EINVAL, 0) (-EINVAL, 0) (-EINVAL, 0)

So v1 restores the old batching behavior for ordinary writes. The
registered-vector batch rejection is unchanged. A single 8-byte
value split across iovecs or crossing a 4 KiB page boundary still
works with WRITEV_FIXED on stock and v1. An empty registered iovec
returns -EFAULT during import on all three kernels.

All 148 expected outcomes matched on each of 10 boots: one stock,
one revert, and three v1 boots per architecture. All six v1 boots
also passed 11/11 eventfd kselftests and 13/13 supplemental syscall
checks. The matrix covered short and malformed tails, empty and
split segments, reserved values, counter saturation, RWF_NOWAIT on
a blocking fd, and both normal and forced-async ring submissions.

io_vec_fill_bvec() can split a user iovec at a page boundary, so
applying the same segment-length rule to ITER_BVEC would make the
result depend on buffer placement. I'd keep this fix scoped to
restoring the old behavior and leave registered-buffer batching
unchanged. Does that scope make sense?

Thanks,
Tian Xun
