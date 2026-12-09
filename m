Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785401;
	b=FwInR/Zx0fH+dNr7j2czLk1ZbuUolcUauA8vxH/2yunrhFyKSQCQ9SVzsEV6EaoMyBag
	 l8bLe9uBZBhmZUYtnFAUzDlApxQRm3s3Xoymg8Czm5YHUf9QhebVcuThH8ctctDKSW63m
	 ++WPkAAGuHa24ElGW3SGidC3WaRAxrfbUKYH3uLcAZKv4NYVCg9SSoR/+4WuCdz1v2scz
	 cy66bpiBtskohcNn+fSWhE1nOXwQ/bVkCZWRg/x4a9jAXcPS9DSERLLgEpajv6i0s/R4p
	 V5LTiWVKAh0mU24YKphO1SRE0rwfbOlV8st1nKvSzImd/IldcNth1XWRDIqU4QkEqaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
	b=3Md5s9VpgZ1vOqy5wVeLBT0Z62oBFKgtCkU2sPg0dPRC6cTIftUg8ONjZOnM/F6fK0b1
	 6jYj5NwbvyKh2lnwnDqPOG0iZChquOLidDiiezhPm8p7OCqvKwgvn9ZSlGvzI4HCxCmVM
	 +LkiFFbnUnJoSYXUTqogCnV3rHwSVyJSmjz//XnPw9C9fp6b1ZXipMBoiMMk2RM4Vbfm4
	 A7um6tKlY8zMOImrPp+lvddetE6l/DroiurfpWs+hKf1zHBtsGOzAP8FFqtp2UsXvscPb
	 9851F8DESG69wBlX0s5pIj62XPxQz5Vz9OLuGocnfnUqoowAbNQqiTHJff/ii3b1piw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IADh8D0g;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A31606A6A7
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A31606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IADh8D0g
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so250577a91.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785400; x=1797390200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
        b=IADh8D0gdj2WThI0J2PFykZ1uDl76M4+98bfPs05lbsfhxKBCT2wV5Oz5EMxx01xh+
         4YJaz4NmfE+oOklXYiEl6pg3FTjUZGWzdU0zJCMKWF1xSx2v4lEF/jZX0K/nVmkIKocE
         26nPbLFQhVrHr7R0ZKSPvlDyh1ChPYT1VPaS4z/ls/x5AF0EhrKOYf6mCz203jchnxFT
         EoLhvG5j+I7zuhORMd1yg/HvI2MZgcPBGyomVGAau5cbuR6ieA/LzM8ya/viJq4K+Wut
         nqkdSwCivemGH5J4mC23x9tuzQECKQe3yJ1cGp3rMoOZXGKCHD6gu9UASnuUV5/cj95m
         qO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785400; x=1797390200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
        b=Du0qD6GwpiQZfI7WyCid1+MWWi1XVeV+FClCAdFl/RZhqqjEXruNGHvCHefaoWYkV7
         Og6OOHp22AzrzG4xtQDAUn3nQzOshaf9A3Ps+6inaBd2W7iaNDjAPbQiJF5UqjWeg6u0
         NzMBSvPok+V/xeklx09oY3Kkggv0rSSRxYxjdu0qayLHTTKEnH7597os3HRgNjcrc1Mb
         uqIFjQwlpZ0dwpHUeEo+/d5eKrS8xHu3mlqca7RllcucIMJGtL6yWOJ5r+JBqBR0/51f
         +CaYQGzWlhEM7lfvtEEoAteZ9GUXGIbGYavVPhHYdwm8SNvI+j7wIxQNuayjCN3yUkB3
         qGbQ==
X-Forwarded-Encrypted: i=1; AL+hErFdWqHVqiuFUqFZ+TusE97u2L7HvoBkyG1VysXRvX1WxzJ9GHVNoObVLRKo00jZ/eLgGaLWpanck6pV1NkMBvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcEPr7qRaba3eH9kzDUAUZXuiRy2c1csbF6omvxFd9IVZN0Gnr
	QMu76560a4MCSTynWNer4eEsWW8Yj6EKimd8tHmAaSVxm+zWXV/dbpZ8pFy3QTsqVZN4YKhHbiA
	Ul6Qju4wxfPKdHXKeM8xXsK5K5k0MmTtje23I
X-Gm-Gg: AZFdTZdUbvkiVDD410Mr+g/Oc1iuJhnoiIrHhZUmQDn9gJJVuOKyniMgHFvpgZDmBkI
	OSxnHR1wGSNWjiEvvTxHrXBh6QFfvXGBFTD4kCDmA6+gW3M8+k4eyduQTgdGdAZ/D1fQnjBkFKI
	6XWcPyrfFbI2y4PH5IBLJRusLfO8f0lkyScn5loDNCmgze6a0DdPCR28vmdai6qaqwALgJ72gGE
	ya0BDeFMuIy7Uh65751yXz8egL0jW45M//1mAgvZ1oENn9LIAk66Xwou64aDdxGxCleVHM88cBl
	hBxr7fFkSDsX8qCMBD5iXgq7rMRNfbut235K3+OzW2nMTExwnWmf04tba2BDKADiazPwy/hi3jN
	2VAzc7GkbUUJVksTzh8JCwW98RipmmZzLPZE=
X-Received: by 2002:a17:90b:1812:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b86f6ce77amr1660326a91.23.1796785400242;
        Tue, 08 Dec 2026 19:03:20 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87321e140sm295778a91.5.2026.12.08.19.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:20 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 784FF4012F;
	Tue,  8 Dec 2026 20:03:19 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 75916DCE148; Tue,  8 Dec 2026 20:03:19 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v4 5/7] selftests: net: py: add a timeout argument to bkg()
Date: Tue,  8 Dec 2026 20:01:15 -0700
Message-ID: <20261209030310.1207320-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

Let callers override the 20-second context-exit timeout for
long-running commands.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index fde640bb903d..ecdd10df3e00 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -239,11 +239,12 @@ class bkg(cmd):
     """
     def __init__(self, comm, shell=None, fail=None, expect_fail=None,
                  ns=None, host=None, exit_wait=False, ksft_ready=None,
-                 ksft_wait=None):
+                 ksft_wait=None, timeout=20):
         super().__init__(comm, background=True,
                          shell=shell, fail=fail, expect_fail=expect_fail,
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
+        self.timeout = timeout
         self.terminate = not exit_wait and not ksft_wait
         self._exit_wait = exit_wait
         self.check_fail = fail
@@ -263,7 +264,8 @@ class bkg(cmd):
         if self.proc.poll() is None:
             terminate = terminate or (self._exit_wait and ex_type is not None)
         return self.process(terminate=terminate, fail=self.check_fail,
-                            expect_fail=self.expect_fail)
+                            expect_fail=self.expect_fail,
+                            timeout=self.timeout)
 
 
 GLOBAL_DEFER_QUEUE = []
-- 
2.50.1

