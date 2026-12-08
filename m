Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711013;
	b=cW9rto7FA4cDpuX+YF8I2iVigo69jve5mkYGzlj4eQTAWHfWdwgoiMwYib97ux5cCTyI
	 OisadWRpkNBGLmGln6R174pAe6RlZkFCKhPQjYTO9WlI1aS9bGDqa1AyCZestdbxY7n+Y
	 lnIKtX8nv1hXYPX5mVBzvcEYAOVzAUjKZDKJ2CBpNCGWcZIVjz5szwQtsmAHU+tIrTjrN
	 zaRnLWo0/dEbTpx/JRD5zZDJaXMEKipyd4CRdQiD7rVu3JmKy15dno1oKqo3ALIMfxEB6
	 r5ehUAFzwA1V7nG3Wok+B2q2aNXezl9EN5AQ0jNYfWhZb2NGkQLyHrx46wLgERSR1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
	b=a2u4XOCcZ2djo67pL7M541D3FHNRWdQpluCSV1joRimQWDJ/+gY2G/acv7RID26noXcc
	 CQOFcnaEaTTfgP7LB36tDOHduo/qCtjCNMvpio0u/Qk0GL1H6+R4ws2LRL3M+F7+NyMwa
	 JKkK0CEX1/N5Cit4izpesZDeN18mEtz0ow8g5E27raVLjjnudZ1NQx0/4u3ez/KvEk4E1
	 7UyGDviv92ma+MUFy1CmN7psoKFdbiZr2ey78Au3017HVp64O6QNY+GUVFSWqOoZjKBRQ
	 ZSE02BVTlgwuNbry6ouucnrMRQB1OLfbyFQAlsoMkOsWWGqvC2huC/7EcdgrCg8MR7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Rm71K4F/";
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9100E606A338
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 06:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9100E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Rm71K4F/
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db89857abso3390242d50.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 22:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711011; x=1797315811; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=Rm71K4F/CGyhdfGwiLQxif0dakzYCyEmoIFX5IE/xRPnNVq7pX3fekAclWBGC21ErT
         6VsaiKVby1KUkh40se7/Nx9Qvcqed/U0mU1IR6QQ/KJa2G9thmhdq0fknMHU4FpxUpsG
         54KPLlu4iUM3/ugfY8Gkm2fqwqNj7mllr+KO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711011; x=1797315811;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2LIr8GKJimIhM7/fZ3nbXwXtYYqOMSkCEfa9ENSDas=;
        b=pubhBWIn/ZrC7bs+nI1eaboVmqax24lkHm6wOiExyIstjtmxrO2/FhISpgMs/b4sz9
         usxsDktiuF+WOkbRdS3JrnQLnGONOV2mxYooXamCK1ZC2LQEGzmqhvt6Z2JVIGcAP2fz
         B/ap6OguB2bel5romU55u0DQUOKPf8MZHzZaNHOBw/mk2oXy7k2sKZDUezD+PCQu5Hjl
         RdW+AX1uhqz99HmVTbl89dSrFxiO4kHsYixljq+xqKiNkKpLlzaHK+C7AwLVF5vprXhY
         vbgBPgkFYl8dCu5xIalgdCX1IFNEtAN+iVuD1fyA8p9kpuDbXX+4ZxduGwK6MmKHhDYJ
         VXZQ==
X-Forwarded-Encrypted: i=1; AL+hErGpLfTCeD6nwWXE/gZ7BD6SKS0JCHFJWxF70svqH25NAaLhoyNkFrLiFiuyL7KIoslFP/+Z0sdnlr5Yr/Rv4IA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAbFAiMDoyNmOhgFQQMPBGQQ4koH4wG4u5doA/ZYC5o2eTE77s
	3IMC+fAfp2tvGlfFTHj4NcCfMXjNt2FHgdenn0FHwNFqzy4hn5Sub1Ce0sgtv3mpjMg=
X-Gm-Gg: AZFdTZcO+FPHayXVkEWEuzRbwrdYSptdhapCj2ZQzb+78OuwCmd3pYQtztdVpcoMciW
	o29SRTxhAqO+JbI0O+uSiZ0mNtjMBHHTC5S/t+x8KOW4NO7ZQQGjLGdze+F3rfik4c4yZBb/fIw
	uaKXaZ7ZNs0FA2U0Ln29HIUK9SoUUgrJxnGE/XJI6LVL2n8kXwu5Urp5UXXukyS3mb4v035bIW8
	YF0fYJ/1L+lvJq6J97fP62q6nPnTzScSvB0245OagDNXn0mfRfrhjRCqcl+ND/M3GzT0rcuBo4L
	ke0vX+5QQ7s3LsvcFdxsC5ym14Db2mhFS3v0mm15mHJIawZhpsMsYwYz59/sMtSFtjCt+UJpwqa
	6xLJe4+BwbR0f1oqCqFv0wbUxqyYropQnWgUBbvDt/C6ZvtOYsgcEuqlsVSFMjS2nvZf4jAzKMS
	5bO8pgVDyUZUFrDWA0liIMmmo5L55qm1UrewsdN49Vs2ZMnU965P3Jhw+YjcCvCXZxosoF37d7A
	idS58j/kacKG9WvoAgNBDSfWYgr6rD9cHMW7WYhxrFZeIZKqm5u/zuhghJCMXmj9CvlDijeNzSS
	By+LBmVbL2wPOIzvBsVW+sZVTSRHeQPaL6DTzGpzZNI1fqGITienQKzkNcrZOMO2Wd955dSb4cY
	QR1sD9XPqWU6cgHqyTUigV3Qa5tCRR0Qh27pUylzytGyWzyeiHQ3yZS0doZTs6i4O7VBKVgHset
	vhZl1Vt4TsK7bKyVZPYoCqjeJZGI5XyMiMj7YzwCTb8ABt0Vz1H8AKZTvdAWaxWwrA5d/FKBqfu
	vEf2gYK9NGKe1rP8q/ENVo=
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id 956f58d0204a3-67f724cb681mr4753405d50.119.1796711011511;
        Mon, 07 Dec 2026 22:23:31 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bbc4sm5789124d50.17.2026.12.07.22.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:30 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:27 -0800
Message-ID: <ed2f5a38d7a7fb4adb21d1f74bf389ada90572e3.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] liveupdate: Check the ioctl number before reading the
 user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() read the size from the first u32 of
the argument before they check that the command matches the op in its
table slot. So a command from another driver whose _IOC_NR() happens to
fall inside the table gets EFAULT when its argument is NULL or otherwise
unreadable, but according to liveupdate.h, this should be ENOTTY. For
example, with a NULL argument, TCGETS on /dev/liveupdate and _IO('T',
0x40) on a session fd both fail with EFAULT.

To fix this, let's look up the op and compare its ioctl_num before
calling get_user(), as fwctl_fops_ioctl() already does.

Fixes: 81cd25d263a1 ("liveupdate: luo_core: add user interface")
Fixes: 16cec0d26521 ("liveupdate: luo_session: add ioctls for file preservation")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/luo_core.c    | 7 ++++---
 kernel/liveupdate/luo_session.c | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..0dc6c1c81c10 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -396,14 +396,15 @@ static long luo_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (nr - LIVEUPDATE_CMD_BASE >= ARRAY_SIZE(luo_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	err = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (err)
 		return err;
 
-	op = &luo_ioctl_ops[nr - LIVEUPDATE_CMD_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (ucmd.user_size < op->min_size)
 		return -EINVAL;
 
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..42b70953ff92 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -416,14 +416,15 @@ static long luo_session_ioctl(struct file *filep, unsigned int cmd,
 	if ((nr - LIVEUPDATE_CMD_SESSION_BASE) >= ARRAY_SIZE(luo_session_ioctl_ops))
 		return -ENOIOCTLCMD;
 
+	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
+	if (op->ioctl_num != cmd)
+		return -ENOIOCTLCMD;
+
 	ucmd.ubuffer = (void __user *)arg;
 	ret = get_user(ucmd.user_size, (u32 __user *)ucmd.ubuffer);
 	if (ret)
 		return ret;
 
-	op = &luo_session_ioctl_ops[nr - LIVEUPDATE_CMD_SESSION_BASE];
-	if (op->ioctl_num != cmd)
-		return -ENOIOCTLCMD;
 	if (!luo_ioctl_type_valid(session, op))
 		return -EINVAL;
 	if (ucmd.user_size < op->min_size)
-- 
2.56.1

