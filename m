Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271700;
	b=rMDCIevK+viGHxLwJa7cKNe6qfzWBHqPVnjtc+VJPio6wbunqvtuAxQoSGSuz3QX6w9A
	 xREZ3gb+DJQqMtg49Wu+0BOIEdGYhQ4EnrWAHYsbNY9lGfrkFjwUmJcWfOkKrsmTz6FgA
	 uPAcbrod3gmN8PFPn0cNuL+M9jxWS3++Zcri+0cHqlVteFoSVVUKklwxGnbq2Y0t4dp7c
	 B4P5ilb49AKuoYtwgI9zdFVuWn2W8+LTVzrucTJwfvzX66rmgYb1QDarW3n9Tz9pjNe7G
	 TD6DeEnzSu+MywXzlnzQqfH3xBkkXeJDKi2R9HyrYPgxA02yWpwjnl3UcnwrcRmib0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
	b=wlnoIGfisXA6cB7DON+ZcEfVNnlY5TKDnXreOCGIYQYFN1MUhovh5ZsVGWjYyUX4nk1W
	 NfaPYqu8KtGNUivxqK0ngdMK0j8SsfrMuGZPYbjL/c1HSvomtmxuhYmnKB71Nwo126HyT
	 /fYpwKiyFpyytuPgJaOSyHHwf7O2e/KfkoM10lfnBOFiE2aGnabNMRMKXCJQlPC3kBBfr
	 mMVqZviBNcKtEBwr4oqNJ3PkiInfnYF7xMdj0OJRX+iUH/lUg53TEDo/7vkkKLzm70KD2
	 UsyoaVWxZOk/GKlz56LxoJx3ixp4pPU5TCvPYdHIf3fhMYseCumHxZqMWysR5MrCgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOTgvhaI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A0E606A33C
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A0E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOTgvhaI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36601885e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 23:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271698; x=1798876498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=SOTgvhaIoKCUgnE/FbLJqc5Vc2uR5350of2dnSl3s7c30cqVPLOZ0Lm1qwqkXxdPG5
         Pxl/Xf/BCLGU4MIFP4kRlbW02bhpVPyjKmjLA8f3LHc47NMf09W2kVZg4wPmv+9j1BjV
         jg/PFPMfJIgVhnG9gVmmpBHVq+9NUxuxdGpWGSpMjPQWmPmGsFmj+4Lfa4xMexkXzDnp
         D/nBV90LWl9jUe3oANFKQwM3yeh5ekiuhjscnbL+MXoueci07Xksy/O+GjAeZiMjtj5Q
         5d+H+JORZoyMsqo4/+WvX1TLgnPjJBElXiSTQ+5iqKWPYsnjL7zjeKpQHELVt4XXmqxw
         6Q2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271698; x=1798876498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=cMHcGG+Tv8v35aUrTdNHpowp+bfZJSRIzoSur11ebJ+cxdi97J/sGU5haHhJqjxcgM
         +2ip6iCZ4t4uR3f6oAwXwc9q9P7OJICxvEKTxRVLlh2CLjXo1VWeVPSjYWNK4nYfb4ug
         vIqeqkK5fFbOi1xRtUv5wiMZnpT5dil8V437SVI22pghEfPpCicmzaB3LGSLwe0Jf5F9
         P32FF7QmNSo2OakyrF9IgPdbhZXmk+d88cOfZ1hvO6+EUMSkNvh4gE3//Lpha3+bMp5G
         glEXFFApDbRcDJV8qTfhLJTrIyq3WDyCzphIsnF30Pxf+ItPnWRCdeKRkhGq5Lc+ebBV
         Uskw==
X-Forwarded-Encrypted: i=1; AL+hErGqz9978hQHEIYgG/GvtoG86Se7wHv1mq0zd4IswMNKZROXG9GG6UoFNt8o6nxPUJnftVHYY2h66q9vKyPUh6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeFOBdW1gekPueuCdtOE4UtVjyaKEqVTUCRoR90xKoW+6/K/Hm
	Yi9tGiSz6NFoyZaC2rgsnlGNJ5aWpMxx8A1Mtb55x9a28odJhqqixPxf
X-Gm-Gg: AZFdTZdw2MUrMbf//3dv0CrzAXB01OI6be2pGUTci02xOjZJtnroBIBCOFlAGdwobEG
	06yKmi/01WJHLyZm+VlnPOuu+ZTI9ODf2Fqa8dtoQ4nSuAoNss+PmzYraDtx/fhvL8BtK3FqVVu
	9m0zMJBQ4c+TKYzuD/PTgc/N2n+0IHrJw98p2wGgK/rHDGmfb88CD1fzvsgunuKkQKTs5wbU5BE
	2VEXuCzYb1+rRV7gOjbB7m8B3uw3j2/YhZBijwyQNZqWc04aFM2FwZc3hkQ9G5M9qeIuA3P2DAX
	1E7l1Bp+fGTQHpyla6TJwtCKubgHXDcpMinuoAK1gNvKMoRx/3p22+RDg9+/KBmuJ550J1rhUcX
	UdxKjUgXPRdKKlaf5S855MH2vP22UIw0TnDCF1FfhV65ApVK/cOyYy7AnAr6w8le12HxVKYn/2F
	LLfBFv7mNISAZzi4SMzMQefE7cjamrgTlHs8wr0veU7ky2QHL+byTJBtORHYnRxcfUdotviyD1b
	5eHGP/i1ChxbjIsTa8DkeSjAALXvanl839RjQNK/ifG73P2hphfW6EmWksbWNNSUNnzqygN8m8F
	BCvZcAm5SrBoFAjvyDyGAb54tUgOgP29qcWtuOjCtK5kU4vczGMrrplg3hP2JtX3tmEuCxq5Y/M
	AJyXlzxy8nbZollLLRMbsMhVrSiDMD6VigEfULXfV631JDobz6w7U5ZrT+dCOKnLRFj1NdrkrPi
	kEjdnri7Awf9Pg0aKV0ZyUZOOOz6zZmPc7+w==
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdcf8c07b5mr220434225e9.17.1798271698320;
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests: ntb: fix the check for -C so that the exit trap is set
Date: Sat, 26 Dec 2026 10:54:46 +0300
Message-Id: <20261226075446.55545-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
References: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

The script is meant to unload the NTB test modules when it exits, unless
-C is given. The check for that reads "$$DONT_CLEANUP", which the shell
expands to its process ID followed by the text "DONT_CLEANUP". This is
never empty, so the trap is never installed, with or without -C.

When all tests pass this does not show, because each test unloads its
own module at the end. After a failed or interrupted test the module in
use stays loaded, until something else removes it, such as the cleanup()
call at the start of the next run.

Test $DONT_CLEANUP instead.

If a memory window test fails with a window still set up, cleanup() on
exit now removes ntb_tool in this state. That oopses without "ntb:
ntb_tool: fix use-after-free of memory window debugfs files on remove",
which is on the list. The bug is in ntb_tool and is not new: without
this change the next run of the script hits it, in the cleanup() at its
start.

Tested in QEMU, with that fix in ntb_tool: after a failed test the
module is now unloaded and the exit status is kept, and with -C it stays
loaded. After Ctrl-C or SIGTERM in the pingpong test the module is
unloaded too.

Written with an AI coding assistant (Claude).

Fixes: a9c59ef77458 ("ntb_test: Add a selftest script for the NTB subsystem")
Link: https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 321fe0603169..fa5837195ade 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -601,7 +601,7 @@ function cleanup()
 
 cleanup
 
-if ! [[ $$DONT_CLEANUP ]]; then
+if ! [[ $DONT_CLEANUP ]]; then
 	trap cleanup EXIT
 fi
 
-- 
2.34.1

