Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182417;
	b=ZKKC3HMfxZMQp2L84YNZXQhi6uM9ASjaUHhGsbVNePZz+s9pLwIRbEbXnupGYse7Qp/r
	 xPgKzgrsTnoC1M7iy6hczQK4VfRB//rrRemg4utbQpWdyqQW5OWhnGCMN3A9FJbKlBNgc
	 alNCfurWKFLdN76bfaC1lPyNCLgvzVRixlb/bbUxyWU/433YgnDy/VKsZcm0p/nk265t+
	 P8P5ngIV09EWt6h5y/1wWb0i59c9u0+Z4SGHsKWxQ/wFdu8BvHgXqTprQIMxcs5G5mtKR
	 YDezAsPDg9G9nrbBgH19jRO580FnLd948ItpJ93DhFKSl0ro6ynKrIztlOcNn5qUX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
	b=KS2SguR9pRi2fDNuQiKIC5BpDt3bFV0prAoarOxS7RA2UuRUGzF/VxQXENtEqMT+20KS
	 FjfYlbZLjhb6Z79XjX56hRQ8K+CeHzCM+Fzua6wPpwndtDQsyk9sw9ZafiYMTIbRrH2LQ
	 96ZioyuGkyOgYnCMBUxnc/nn0iNQ+NMFiH6R/POcpzhaTWPobg5R7oz3nrrTRkzLfsWVS
	 mEOGXlhw0sMrO94RCDjYPEUASc+gx/2RaOXfPkTJQp0DFuxPI4OgCyZSNeGdxdkerDmeL
	 eYVQ3v4enFo58HiNBsFtaLrfNEBs+7WOH45Z0wWV6gjViYjif2RNSNLHQLGipqRjxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BCC606A31F
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 07:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so4044393eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 23:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182416; x=1798787216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=wwp+8bZsDH8fGTzpHVelhYjRyMJoVFjoha9JHJdStOyZDyTG9BpMvspmlPcJKEDv4M
         CYHl20UrB2PyKygdxQf5tjN5GRCT6f+w14CEcams2FJsg8av8YcYrq0zUbEqxN9R82pr
         Hx9SznjOnBTKVVlRQkEuaZ4DMERoyffvhVSAWD7i407N4429pZNGw4j2xeKwkOMvfLAF
         CcGSsQ9k4I8LPd8oggNnfe5//O9UcPg5tP44zOld5ZrHoqeTLgoN38fH8L6nZrrdEgiP
         TxlJKURV6MrsVMqM3pWVEXV41I4hsvMbWIjslTsjnTmPI/MGuUXkPape7v/kEkcBUMms
         VIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182416; x=1798787216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=C7R8ZVp4wy5lFQlzsWr5waeybYO22lefNgFiAKaqMtqZ0x8Ss2BhTVNA6OGJ8VKX1H
         bZpU9f/eI2GHePt1xnGy/hnOv2wwJh8sNJVsnAkT9WagDa1XpZcZpX316XBHfrNJzCwW
         QVm/XDOJIBqUL8tWc2hTH1iU7Jaa2dlbzog6TQ/Ag3ZyC31lFCsnVrNPgJwaKsfsYdan
         4i+S6kHyb8Ssau+pITHO/rfKZegGvQYM0egz+xBrbwaFKrftnk9pNC50IOSYWrufsRGF
         H+YcUDOjKuXEihyG2Qix5Q+KSTjrbRrn4ygKUFzJQiyxUMWILLZb/cmo+D5701wmuZ5f
         CYrw==
X-Forwarded-Encrypted: i=1; AL+hErHy6tNRaWQyCZwmovLHMOsyZyoiWXxEKNJsgoMSkpDecz15/wy89ISlEsbeBPqy8x3t2Abc6rHe7hq3+RqKrJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlapo3BzGfp4B3JYKhi7tY0LoDMyOFpyp0LgaNMNdsmK0LXJm8
	V9FnJ9BWFEcHpGtrXwkQ2Irh4Y4DA7FSrpjqpTzF96OTGPcqkVN+s/h4
X-Gm-Gg: AZFdTZf2pe4ouYMsuqxURN3Ief5COSXN3PgwFD0EA9GyHuTa8QUdmQIbUMimISVjctr
	oJtUYaUYwr6NjORgKRtOwJCbeiLpl1h7z4sfn6JPTuYa+Il8XjzDGiTCuL8fhbqH+CRZEzrOhbK
	uz3Pwb9df8zFE1RlV/fJvIvUipZ6q9oWUhuc0wftK/AOG1BzVIulfyxkpu3dejfFpLKN6Bu+5fp
	ruJQwHzsmf7F8rqxxza3hGTHlikJg4D6+YLFl0PUwqsRkEtNYACCTnpuyMzhy1mUxgjxv8YymIj
	ObHf37epCpOZ/R9tu73RQ03ZlZDlulcq9rvrJAJpegTxFgFdKoqJI7tMbgOCiX0vUS4g1SpTOWW
	eGkZpCxTiIo/xrHvIrY1UyRWrlbxC46ZUdwG9+LFFVDgTwDiN4zNFtwMlzPuCfExhb6+4LxWrOB
	7MmP4740TXzt7jcvsL4DR0s8s2pnHn5TJ366xJQUdAe/dFTtxfBQzebDFb1E2SFTWJ5GHxRI3/u
	NqqX923MVYIgbqKEn5neCRKrhzxEmm4hAvj7kb5SGmNahIf3OsLy4en0SXKOo5KZB+DOsUZqzeA
	LxbtOfXI5zf/EGT5tN9bpR7owX78KD3sXCLrzyWm+PqyD/zmR6FXYXKk6Lz1Jii3zQ==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15312264eec.29.1798182415695;
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71369026eec.24.2026.12.24.23.06.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com,
	zyr_ms@outlook.com
Subject: Re: [PATCH 1/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Fri, 25 Dec 2026 15:06:42 +0800
Message-ID: <20261225070642.94687-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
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

Hi Daejun,

Tested this patch (with patch 3) on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with patch 3's test (kvm_intel.ept=1):
  x86/async_pf_access_test fails as expected ("Guest read was a write
  fault in the host").

- With the series applied:
  * kvm_intel.ept=1: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  * kvm_intel.ept=0: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  No warnings or errors observed in L1 dmesg.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
