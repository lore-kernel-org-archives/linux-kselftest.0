Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172001;
	b=YSX2X5eyzf0KQVYvMTGPqtaswxY8wedo79HhroV/R5t41sXJTdstJmMxocwXU/WNrDNe
	 pd0fzCisDlATuFq3Gt0uY2SnSlWmHUOomEykb4s93x1YosvN/ahbHV7/b40f1Y0kl0mU8
	 3cGXTp04eDJ1jHFp7lwx6VXpbcC9b2+TE/0LFtf1qpQEnOcF4xhRJ5IkXtE5AbPvqfKuN
	 wbY/gss7yVa2pa3fLZxEvvrGL+504q7sO3hajTNY1//9ZqfkbWsBBhpPVzeYT9AKmcVON
	 DBXvrvBHCpXExWK2iL4xwvbcYeqlHhvv3QhDHAhrPfWFBJ3wvQ220tVtR7ADUvroCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
	b=nbP1iIN1qgyOQc4DvO1fAtgsjVTDlhkLR5kUa434l+xXUP8gPMWrz1v3+i75hj+uwDNg
	 arRZ3yBLj+UyYwyss6vqSp02HMLfBq1KQJBdFtkWHWHON4/KN8PXSb1a2fVRRGCcQbZ4g
	 2/XRNwz21x0Uu3zb/5OYEQI/97Yxyybc/IOctfJqeEMQnW4EkA4otlzpNKOkFjkq/rY4w
	 AI306qqfGMSqcc47Y+ZwsherojCrtDqFsneex/vMtavmQobc7cmEbIgoYl9DWn+En3ANV
	 rbU6D+TEZ601jre5AqOkWETzpxzZYYzUoz/waz9m1ZFF40ivQdhNOCxaPTxNEOpnxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C39606A331
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C39606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1nduNeX
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a543c4bcso12705662a34.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172000; x=1796776800; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=S1nduNeXbqoxlvQyoSvioIhZwSbEZ3Ck/A1uf4k4SwSk24veQeozLKlKp1ri92SRnj
         f2qgD/MQlZAJ9ljzYDL8r2sfwr6tgxoCDnJNKf/aclOOuKnQGVyUeGT0agDN1sGrTO1X
         3/+Wssni9LwseRmodAba/4PJ2vVAnStWzZsAiDxq+wknA5pw8/mSTs9GzDsKUumNOtPt
         oqn89Zx3X6FPi86+/+p2q/eVym6H6c4tgoL1rr+YV1PdH7YUI99SSW7vIJocD6imZV3k
         /SYlT53COqzd1wrOLFINqTjEZ6M9wbSyszVsNGq6dwOhjP7NBH3+4fpKx7WEFtmCRVR3
         isWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172000; x=1796776800;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLfC0epgAvZ1XAd3k6GES3o8rlhE+WZcaUCvPeCwQQY=;
        b=ZQRr5AIaHAp+vQ618YH+5q1/HJ/fC6bd6CNtSlmYyOAIXqk2dh3w7UDddMwVuA6oho
         qQueFo70CU0PMnLKe5G9qly6dVjSCpYlquyf6eag6uCayoLvQNmD+JJJZ0OLHUrsLPa7
         sXLkZT6QHYWp8OWh5UVV9PaNruyAdEdUX+cA0Jk07+6H0vq11LHmtEYgu0rw4pJnKpW0
         6uCfUlST1UnGtmqbYOx1KDVNbwojsp/dv7KMYQFm+wb9MYTLjpUd7fvsuw0xpjJXcjWY
         JAhIQt8PJ9ZAp/SW1dKK+ZYO5+WcHFqeKVnhLnqglyF5C7S+I6tTCpzbBYmDz5cj8Vlt
         EIpg==
X-Forwarded-Encrypted: i=1; AL+hErHKFMBq6B6oLb8eLL599QSrRYPrkiDwXGtNlmzGuZ2RTKlP3W7zPIus/yV3cIYFEE9pJ2eLruEGx5xh5EfXIxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FT3JIMbZKqi7NHOACnoj43LOog0ftiLILv3JvY7PeLeXQ9fW2
	zfseshVmf4BMplVaaah0061I8rb0uwEJHtSjGPt+wOXMmb+Qi+uh954/osfzox+n7RzXCjvIR+F
	mGESF+mATbKUcuw==
X-Received: from ioy27.prod.google.com ([2002:a05:6602:a11b:b0:9c8:85bd:e3c2])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1387:b0:4f4:b62c:a3d8 with SMTP id 5614622812f47-57a0a937f43mr44240197b6e.33.1796171999554;
 Tue, 01 Dec 2026 16:39:59 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:38 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-2-dmatlack@google.com>
Subject: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so that drivers built as modules
can register Live Update file handlers.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.911.g883d8bcb20-goog

